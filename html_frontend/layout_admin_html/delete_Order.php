<?php
include "../../html_backend/orderClass.php"; // Include your orderClass to fetch data

// Create an instance of the orderClass
$orderClass = new orderClass();

// Check if the order ID is provided
if (isset($_GET['ma_donhang'])) {
    $order_id = $_GET['ma_donhang'];

    // Update the order status to 'Đã hủy' (Cancelled)
    $updateStatus = $orderClass->update_OrderStatus($order_id, 'Đã hủy');

    if ($updateStatus) {
        echo "Đơn hàng đã được hủy thành công!";
        header("Location: quanlydonhang.php"); // Redirect back to the order list page
    } else {
        echo "Lỗi trong quá trình hủy đơn hàng.";
    }
}
?>
