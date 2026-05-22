<?php
  
  include "../../../others/config.php";
  check_login_session();
  //print_r($_POST);exit();
  $id = $_POST['id'];
  $res = runQuery("DELETE FROM $complaint_tb WHERE id = '$id'");

  if($res['status']){
    $billDocName = explode("/",$_POST['bill_document']);
    $billDocName = end($billDocName);
    $complaint_number = $_POST['complaint_number'];
    @unlink("../../../uploads/bill-documents/".$billDocName);
    @unlink("../../../customer_forms/".$complaint_number.".pdf");
  }//End if condition

  echo json_encode($res);
?>