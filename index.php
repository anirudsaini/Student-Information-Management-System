<?php 

session_start();

if(isset($_SESSION['username'])) {
    header("location: Teacher Login/HomePage.php");
    exit;
}
if(isset($_SESSION['uniqueId'])) {
    header("location: Student Login/HomePage.php");
    exit;
}

require_once "config.php";

include "Teacher Login/login.php";
include "Student Login/login.php";
include "Student Login/register.php";
include "Teacher Login/register.php";

?>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css" integrity="sha384-TX8t27EcRE3e/ihU7zmQxVncDAy5uIKz4rEkgIXeMed4M0jlfIDPvg6uqKI2xXr2" crossorigin="anonymous">
    <link href="css/sims_theme.css" rel="stylesheet">
    <title>SIMS — Student Information Management System</title>
</head>
<body class="landing-page">

<div class="landing-wrapper">
    <div class="landing-header">
        <span class="crest">🎓</span>
        <h1>Student Information Management System</h1>
        <p>Academic Records &amp; Administration Portal</p>
        <div class="landing-divider"></div>
    </div>

    <div class="portal-row">
        <div class="portal-card">
            <span class="portal-icon">👨‍🏫</span>
            <h2>Teacher Portal</h2>
            <img src="image/TeacherStudents.jpg" alt="Teacher Portal" class="responsive">
            <div class="portal-btn-row">
                <button type="button" class="btn portal-btn-login" data-toggle="modal" data-target="#TeacherLogin">Login</button>
                <button type="button" class="btn portal-btn-signup" data-toggle="modal" data-target="#TeacherSignUp">Sign Up</button>
            </div>
        </div>
        <div class="portal-card">
            <span class="portal-icon">👨‍🎓</span>
            <h2>Student Portal</h2>
            <img src="image/Students1.jpg" alt="Student Portal" class="responsive">
            <div class="portal-btn-row">
                <button type="button" class="btn portal-btn-login" data-toggle="modal" data-target="#StudentLogin">Login</button>
                <button type="button" class="btn portal-btn-signup" data-toggle="modal" data-target="#StudentSignUp">Sign Up</button>
            </div>
        </div>
    </div>
</div>

<!-- Teacher Login Modal -->
<div class="modal fade" id="TeacherLogin" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="" method="post">
                <div class="modal-header"><h5 class="modal-title">👨‍🏫 Teacher Login</h5><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button></div>
                <div class="modal-body">
                    <div class="form-group"><label>Teacher Name</label><input type="text" name="username" class="form-control" placeholder="Enter Teacher Name" required></div>
                    <div class="form-group"><label>Password</label><input type="password" name="password" class="form-control" placeholder="Enter Password" required></div>
                </div>
                <div class="modal-footer"><button type="submit" name="TeacherLogin" class="btn btn-primary px-4">Log In</button><button data-dismiss="modal" type="button" class="btn btn-outline-danger">Cancel</button></div>
            </form>
        </div>
    </div>
</div>

<!-- Teacher Sign Up Modal -->
<div class="modal fade" id="TeacherSignUp" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="" method="post">
                <div class="modal-header"><h5 class="modal-title">👨‍🏫 Teacher Sign Up</h5><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button></div>
                <div class="modal-body">
                    <div class="form-group"><label>User Name</label><input type="text" name="username" class="form-control" placeholder="Enter User Name" required></div>
                    <div class="form-group"><label>New Password</label><input type="password" name="password" class="form-control" placeholder="Enter New Password" required></div>
                    <div class="form-group"><label>Confirm Password</label><input type="password" name="confirm_password" class="form-control" placeholder="Confirm New Password" required></div>
                </div>
                <div class="modal-footer"><button type="submit" name="TeacherSignUp" class="btn btn-primary px-4">Sign Up</button><button data-dismiss="modal" type="button" class="btn btn-outline-danger">Cancel</button></div>
            </form>
        </div>
    </div>
</div>

<!-- Student Login Modal -->
<div class="modal fade" id="StudentLogin" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="" method="post">
                <div class="modal-header"><h5 class="modal-title">👨‍🎓 Student Login</h5><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button></div>
                <div class="modal-body">
                    <div class="form-group"><label>Student ID</label><input type="text" name="uniqueId" class="form-control" placeholder="Enter Student ID" required></div>
                    <div class="form-group"><label>Password</label><input type="password" name="password" class="form-control" placeholder="Enter Password" required></div>
                </div>
                <div class="modal-footer"><button type="submit" name="StudentLogin" class="btn btn-primary px-4">Log In</button><button data-dismiss="modal" type="button" class="btn btn-outline-danger">Cancel</button></div>
            </form>
        </div>
    </div>
</div>

<!-- Student Sign Up Modal -->
<div class="modal fade" id="StudentSignUp" data-backdrop="static" data-keyboard="false" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="" method="post">
                <div class="modal-header"><h5 class="modal-title">👨‍🎓 Student Sign Up</h5><button type="button" class="close" data-dismiss="modal"><span>&times;</span></button></div>
                <div class="modal-body">
                    <div class="form-group"><label>Student ID</label><input type="text" name="uniqueId" class="form-control" placeholder="Enter Student ID" required></div>
                    <div class="form-group"><label>New Password</label><input type="password" name="password" class="form-control" placeholder="Enter New Password" required></div>
                    <div class="form-group"><label>Confirm Password</label><input type="password" name="confirm_password" class="form-control" placeholder="Confirm New Password" required></div>
                </div>
                <div class="modal-footer"><button type="submit" name="StudentSignUp" class="btn btn-primary px-4">Sign Up</button><button data-dismiss="modal" type="button" class="btn btn-outline-danger">Cancel</button></div>
            </form>
        </div>
    </div>
</div>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js" integrity="sha384-DfXdz2htPH0lsSSs5nCTpuj/zy4C+OGpamoFVy38MVBnE+IbbVYUew+OrCXaRkfj" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/js/bootstrap.bundle.min.js" integrity="sha384-ho+j7jyWK8fNQe+A12Hb8AhRq26LrZ/JpcUGGOn+Y7RsweNrtN/tE3MoK7ZeZDyx" crossorigin="anonymous"></script>
</body>
</html>
