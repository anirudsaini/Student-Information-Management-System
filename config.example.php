<?php
// Rename this file to config.php and fill in your database credentials
$conn = mysqli_connect("localhost", "root", "", "student_details_mini_project_");

if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}
?>
