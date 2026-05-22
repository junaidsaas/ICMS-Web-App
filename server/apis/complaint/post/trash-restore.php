<?php
  
  include "../../../others/config.php";
  check_login_session();
  //print_r($_POST);exit();
  $id = $_POST['id'];
  $status = $_POST['before_trash_status'];
  $res = runQuery("UPDATE $complaint_tb SET status = '$status', before_trash_status = '' WHERE id = '$id'");
  echo json_encode($res);



?>