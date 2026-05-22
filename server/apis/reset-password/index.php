<?php

    include "../../others/config.php";
    check_login_session();
    $id = $_POST['id'];

    $data = fetchDataFromDB("SELECT password FROM $users_tb WHERE id = '$id'");
    $data = $data['data'][0];

    if(trim($data['password']) === trim($_POST['current_password'])){
        $newPassword = $_POST['new_password'];
        $res = runQuery("UPDATE $users_tb SET `password` = '$newPassword' WHERE id = '$id'");
    }else{
        $res = array('status' => false, 'error' => 'Incorrect password');
    }//End if condition

    echo json_encode($res);
    
?>