<?php
header('Content-Type: text/html; charset=UTF-8');

$host = 'localhost';
$db   = 'doan_web';
$user = 'root';
$pass = '';
$port = 3307;

$conn = mysqli_connect($host, $user, $pass, $db, $port);
if (!$conn) {
    echo "❌ Kết nối thất bại: " . mysqli_connect_error();
    exit;
}
mysqli_set_charset($conn, "utf8");


$graph = [
    "laptop" => ["acer", "asus", "apple", "lenovo", "hp", "dell"],
    "acer"   => ["gaming", "pin trâu", "văn phòng", "i7", "ryzen"],
    "asus"   => ["gaming", "mỏng nhẹ", "i7", "ryzen"],
    "lenovo" => ["bền", "văn phòng", "i5"],
    "hp"     => ["thiết kế", "văn phòng"],
    "dell"   => ["sinh viên", "bền"],
    "gaming" => [], "pin trâu" => [], "văn phòng" => [],
    "i7" => [], "ryzen" => [], "mỏng nhẹ" => [], "bền" => []
];


function dfs_search_path($graph, $start, $goal) {
    if (!is_array($graph) || !is_string($start) || !is_string($goal)) return [];
    $stack = [[$start]];
    $visited = [];

    while (!empty($stack)) {
        $path = array_pop($stack);
        $node = end($path);
        if (!in_array($node, $visited)) {
            $visited[] = $node;
            if ($node === $goal) return $path;
            if (isset($graph[$node])) {
                foreach ($graph[$node] as $n) {
                    if (!in_array($n, $path)) {
                        $newPath = $path;
                        $newPath[] = $n;
                        $stack[] = $newPath;
                    }
                }
            }
        }
    }
    return [];
}


$messageRaw = "";
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (!empty($_POST['message'])) {
        $messageRaw = trim($_POST['message']);
    } else {
        $body = file_get_contents('php://input');
        $decoded = json_decode($body, true);
        if (is_array($decoded) && isset($decoded['message'])) {
            $messageRaw = $decoded['message'];
        } else {
            parse_str($body, $parsed);
            if (isset($parsed['message'])) $messageRaw = $parsed['message'];
        }
    }
}

if ($messageRaw === "") {
    echo "🤖 Vui lòng nhập câu hỏi (ví dụ: 'Laptop Acer i7 16GB' hoặc 'Acer').";
    mysqli_close($conn);
    exit;
}

$message = mb_strtolower($messageRaw, 'UTF-8');


$brands = ['acer','asus','lenovo','hp','dell','apple','macbook','msi'];
$foundBrand = null;
foreach ($brands as $b) {
    if (mb_strpos($message, $b) !== false) {
        $foundBrand = ($b === 'macbook') ? 'apple' : $b;
        break;
    }
}

$cpuKeywords = ['i3','i5','i7','i9','ryzen 3','ryzen 5','ryzen 7','m2','m3'];
$foundCpu = null;
foreach ($cpuKeywords as $c) {
    if (mb_strpos($message, $c) !== false) { $foundCpu = $c; break; }
}

$foundRam = null;
if (preg_match('/(\d+)\s*gb/i', $message, $m)) $foundRam = $m[1] . 'GB';

$foundPrice = null;
if (preg_match('/\b(\d{3,7})\b/', $message, $m2)) $foundPrice = (int)$m2[1];

$output = "";


function renderProduct($r) {
    $priceText = is_numeric($r['price']) ? number_format($r['price'], 0, ',', '.') : $r['price'];
    $imagePath = "./html_backend/" . htmlspecialchars($r['image']);
    return "
    <div style='
        border:1px solid #ccc;
        border-radius:10px;
        padding:12px;
        margin:10px 0;
        background:#fafafa;
        text-align:center;
        display:flex;
        flex-direction:column;
        align-items:center;
        box-shadow:0 2px 6px rgba(0,0,0,0.1);
        transition:transform 0.2s ease;
    ' onmouseover='this.style.transform=\"scale(1.02)\"' onmouseout='this.style.transform=\"scale(1)\"'>
        <img src='" . $imagePath . "'
             alt='Laptop'
             style='width:150px; height:auto; border-radius:8px; object-fit:cover; margin-bottom:8px;'>
        <div style='font-weight:bold; font-size:16px; color:#333; margin-bottom:6px;'>
            " . htmlspecialchars($r['name']) . "
        </div>
        <div style='font-size:14px; color:#555; line-height:1.6;'>
            Danh mục: " . htmlspecialchars($r['category']) . "<br>
            CPU: " . htmlspecialchars($r['cpu']) . "<br>
            RAM: " . htmlspecialchars($r['ram']) . "<br>
            Lưu trữ: " . htmlspecialchars($r['luu_tru']) . "<br>
            <span style='color:#d9534f; font-weight:bold;'>Giá: " . $priceText . " USD</span>
        </div>
    </div>";
}


if ($foundBrand) {
   
    $path = dfs_search_path($graph, 'laptop', $foundBrand);
    if ($foundCpu) {
        $path[] = $foundCpu;
    }
    if ($foundRam) {
        $path[] = $foundRam;
    }
    if (!empty($path)) {
        $output .= "🔎 DFS path: " . implode(" → ", $path) . "<br>";
    } else {
        $output .= "⚠️ Không tìm thấy đường đi phù hợp.<br>";
    }

   


    $sql = "SELECT name, category, cpu, ram, luu_tru, price, image FROM products WHERE 1=1";
    $params = []; $types = "";

    $sql .= " AND (LOWER(category) LIKE ? OR LOWER(name) LIKE ?)";
    $likeBrand = '%' . strtolower($foundBrand) . '%';
    $params[] = $likeBrand; $params[] = $likeBrand; $types .= 'ss';

    if ($foundCpu) { $sql .= " AND LOWER(cpu) LIKE ?"; $params[] = '%'.strtolower($foundCpu).'%'; $types .= 's'; }
    if ($foundRam) { $sql .= " AND LOWER(ram) LIKE ?"; $params[] = '%'.strtolower($foundRam).'%'; $types .= 's'; }
    if ($foundPrice) { $sql .= " AND price <= ?"; $params[] = $foundPrice; $types .= 'i'; }

    $sql .= " ORDER BY price ASC LIMIT 10";

    $stmt = mysqli_prepare($conn, $sql);
    if ($stmt) {
        if (!empty($params)) {
            $bind_names[] = $types;
            for ($i=0; $i<count($params); $i++) {
                $bind_name = 'bind'.$i;
                $$bind_name = $params[$i];
                $bind_names[] = &$$bind_name;
            }
            call_user_func_array([$stmt, 'bind_param'], $bind_names);
        }

        mysqli_stmt_execute($stmt);
        $res = mysqli_stmt_get_result($stmt);

        if ($res && mysqli_num_rows($res) > 0) {
            $output .= "<br>💻 Các sản phẩm phù hợp:<br>";
            while ($r = mysqli_fetch_assoc($res)) {
                $output .= renderProduct($r);
            }
        } else {
            $output .= "<br>⚠️ Không tìm thấy sản phẩm phù hợp.";
        }

        mysqli_stmt_close($stmt);
    } else {
        $output .= "<br>❌ Lỗi truy vấn DB.";
    }

    echo $output;
    mysqli_close($conn);
    exit;
 }


$keywords = [
  'chào' => "👋 Xin chào bạn! Mình có thể giúp gì?",
  'hello' => "👋 Hello! Bạn muốn tìm laptop hãng nào?",
  'tư vấn laptop' => "🛍️ Bạn có thể nói rõ ngân sách hoặc cấu hình bạn mong muốn không?",
  'cấu hình' => "Bạn có thể nói rõ cấu hình cụ thể không ?",
  'laptop' => "👋 Bạn muốn tìm laptop hãng nào?",
  'mua laptop' => "🛍️ Bạn có thể nói rõ ngân sách hoặc cấu hình bạn muốn không?",
  'cảm ơn' => "👋 Xin chào bạn!",
];

$found = false;
foreach ($keywords as $key => $reply) {
    if (mb_strpos($message, $key) !== false) {
        echo $reply;
        $found = true;
        break;
    }
}

if (!$found) {
    echo "🤖 Mình chưa hiểu ý. Bạn thử hỏi rõ hơn nhé!";


         echo "🤖 Hãy hỏi mình VD:Laptop Acer cấu hình i7!";
}


mysqli_close($conn);
?>
