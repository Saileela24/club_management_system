<?php
session_start();
include "config.php";

$user = $_SESSION['user'] ?? '';
$sql = "SELECT wname, wdate, wtime, venue FROM workshop ORDER BY wdate ASC";

//$result = $conn->query($sql);
$result = $conn->query("SELECT * FROM workshop WHERE resource_status = 'Approved' ORDER BY wdate DESC, wtime DESC");

if ($result->num_rows > 0) {
    echo "<ul>";
    while ($row = $result->fetch_assoc()) {
        echo "<li><strong>{$row['wname']}</strong> - {$row['wdate']} at {$row['wtime']}, Venue: {$row['venue']}</li>";
    }
    echo "</ul>";
} else {
    echo "You are not registered for any events.";
}
$conn->close();
?>
