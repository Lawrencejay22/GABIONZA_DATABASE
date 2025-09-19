<?php
$conn = mysqli_connect("localhost","root","","ljay");
if(!$conn){ 

    die("connection failed");
    
}

$username=$_POST['username'];
$password=$_POST['password'];

//sql table
$sql = "SELECT * FROM employees WHERE username = '$username' AND password = '$password'";
$result = mysqli_query ($conn,$sql);                           

if(mysqli_num_rows($result)> 0){
    echo"you fully successful";
    exit();
}else{
    echo"invalid password or email";
}

mysqli_close($conn);
?>