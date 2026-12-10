<?php
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\Exception;

// Nạp autoload của Composer
require '../vendor/autoload.php';

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $name = htmlspecialchars($_POST['name']);
    $email = htmlspecialchars($_POST['email']);
    $message = htmlspecialchars($_POST['message']);

    $mail = new PHPMailer(true);

    try {
        // Cấu hình SMTP
        $mail->isSMTP();
        $mail->Host = 'smtp.gmail.com';
        $mail->SMTPAuth = true;
        $mail->Username = getenv('SMTP_USERNAME') ?: ''; // Gmail của bạn để gửi đi
        $mail->Password = getenv('SMTP_PASSWORD') ?: ''; // App Password
        $mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;
        $mail->Port = 587;

        // Cấu hình email gửi đi
        $mail->addAddress(getenv('CONTACT_EMAIL') ?: $mail->Username);
        $mail->setFrom($email, $name); // Email người gửi
        
        

        // Nội dung email
        $mail->isHTML(false);
        $mail->Subject = 'New Contact Form Submission';
        $mail->Body = "You have received a new message:\n\nName: $name\nEmail: $email\n\nMessage:\n$message";

        $mail->send();

        // Điều hướng về lại trang contactus.html với thông báo thành công
        echo "<script>
                alert('Your message has been sent successfully!');
                window.location.href = '../contactus.html';
              </script>";
        exit();
    } catch (Exception $e) {
        // Điều hướng về lại trang contactus.html với thông báo lỗi
        echo "<script>
                alert('There was an error sending your message. Please try again.');
                window.location.href = '../contactus.html';
              </script>";
        exit();
    }
}
?>
