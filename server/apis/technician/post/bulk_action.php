<?php
    include "../../../others/config.php";
    check_login_session();

    $status = $_POST['status'];
    $successRes = array();
    $errorRes = array();        
    foreach($_POST['technician_ids'] as $value){
        $data = runQuery("UPDATE $technician_tb SET `status` = '$status' WHERE id = $value",$value);
        if($data['status']){
            $successRes[] =  $data['id'];
        }else{
            $errorRes[] =  $data['id'];
        }//End if condition
    }//End foreach
    $res = array('status' => true, 'success' => $successRes, 'error' => $errorRes);
    echo json_encode($res);





?>