<?php
    include "../../../others/config.php";
    check_login_session();
    $id = $_GET['id'];
    $res = fetchDataFromDB("SELECT * FROM $complaint_tb WHERE id = '$id'");

    if($res['status']){
        $res['data'] = $res['data'][0];
    }//End if condition

    echo json_encode($res);

?>