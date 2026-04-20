<?php

session_start();
if(isset($_SESSION['username']) != true)
{
    header("location: ../../index.php");
    exit;
}
include '../../config.php';

$id = mysqli_real_escape_string($conn, $_GET['id2']);
$deletequery = "DELETE FROM `student_details` WHERE `Student ID` = '$id'";
$query = mysqli_query($conn, $deletequery);
if($query){
    $_SESSION["DeletedStudent"] = true;
    header("location: StudentsList.php");
}
?>
