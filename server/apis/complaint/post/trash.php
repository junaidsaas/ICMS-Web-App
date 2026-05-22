<?php
  
  include "../../../others/config.php";
  check_login_session();
  //print_r($_POST);exit();
  $id = $_POST['id'];
  $before_trash_status = $_POST['status'];
  $res = runQuery("UPDATE $complaint_tb SET status = 'trash', before_trash_status = '$before_trash_status' WHERE id = '$id'");
  echo json_encode($res);



?>