<?php
    include "../../../others/config.php";
    check_login_session();
    $id = $_GET['id'];
    $res = fetchDataFromDB("SELECT * FROM $users_tb WHERE id = '$id'");

    if($res['status']){
        $res['data'] = $res['data'][0];
        if(@$res['data']['profile_image']){
            $res['data']['db_image'] = $domainPath."/uploads/user-profile-images/".$res['data']['profile_image'];
        }//End if condition
    }//End if condition

    echo json_encode($res);

?>