<?php
include "includes/db.php";

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $stmt = $pdo->prepare("INSERT INTO bookings 
        (course_id, full_name, email, phone, start_date, end_date, notes, total_price) 
        VALUES (?, ?, ?, ?, ?, ?, ?, 
            (SELECT price FROM courses WHERE id = ?))");

    $stmt->execute([
        $_POST['course_id'],
        $_POST['full_name'],
        $_POST['email'],
        $_POST['phone'],
        $_POST['start_date'],
        $_POST['end_date'],
        $_POST['notes'],
        $_POST['course_id']
    ]);

    $booking_id = $pdo->lastInsertId();

    // We can tthen redirect to payment gateway here...
    header("Location: payment_gateway.php?booking_id=$booking_id");
    exit;
}
