<?php
include "config.php";
$club = $_POST['club'];
$sender = $_POST['sender'];
$message = $_POST['message'];

$stmt = $conn->prepare("INSERT INTO club_chats (club, sender, message) VALUES (?, ?, ?)");
$stmt->bind_param("sss", $club, $sender, $message);
$stmt->execute();
?>