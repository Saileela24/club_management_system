<?php
include "config.php";
session_start();

$usn = $_SESSION['user'] ?? '';
$club = $_POST['club'] ?? '';

if (!$usn || !$club) {
    echo "❌ Missing student or club name.";
    exit();
}

// Prevent duplicate enrollment
$check = $conn->prepare("SELECT * FROM enrollments WHERE usn = ? AND club = ?");
$check->bind_param("ss", $usn, $club);
$check->execute();
$res = $check->get_result();

if ($res->num_rows > 0) {
    echo "❗ You are already enrolled in this club.";
    exit();
}

// Insert into enrollments
$stmt = $conn->prepare("INSERT INTO enrollments (usn, club) VALUES (?, ?)");
$stmt->bind_param("ss", $usn, $club);

if ($stmt->execute()) {
    echo "✅ Enrollment successful!";
} else {
    echo "❌ Enrollment failed: " . $stmt->error;
}
$conn->close();
?>