<?php
    include "../../../others/config.php";
    check_login_session();
    $id = $_GET['id'];
    $res = fetchDataFromDB("SELECT * FROM $items_tb WHERE id = '$id'");

    if($res['status']){
        $res['data'] = $res['data'][0];
        if(@$res['data']['item_img']){
            $res['data']['db_image'] = $domainPath."/uploads/item-images/".$res['data']['item_img'];
        }//End if condition
    }//End if condition

    echo json_encode($res);

?>