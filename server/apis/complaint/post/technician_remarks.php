<?php
  
  include "../../../others/config.php";
  check_login_session();
  //print_r($_POST);exit();
  $id = $_POST['id'];
  $note =  addslashes($_POST['technician_note']);
  $res = runQuery("UPDATE $complaint_tb SET technician_note = '$note' WHERE id = '$id'");
  echo json_encode($res);

?>