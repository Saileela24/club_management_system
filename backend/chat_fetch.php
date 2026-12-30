<?php
include "config.php";
$club = $_GET['club'] ?? 'Dance Club';

$sql = "SELECT * FROM club_chats WHERE club = ? ORDER BY created_at DESC LIMIT 50";
$stmt = $conn->prepare($sql);
$stmt->bind_param("s", $club);
$stmt->execute();
$result = $stmt->get_result();

while ($row = $result->fetch_assoc()) {
  echo "<div><strong>" . htmlspecialchars($row['sender']) . ":</strong> " . htmlspecialchars($row['message']) . "</div>";
}
?>