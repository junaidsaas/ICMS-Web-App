<?php
    include "../../../others/config.php";
    check_login_session();

    if(@$_POST['id']){
        $id = $_POST['id'];
        $action = 'update';
        $whereCon = "id = '$id'";
    }else{
        $id = false;
        $action = 'insert';
        $_POST['status'] = 'active';
        $_POST = addMoreDetails($_POST);
        $whereCon = '';
    }//End if condition

    $res = postDataWithFile(
        $_POST,$items_tb,$action,array(),$whereCon,$id,
        @$_FILES['item_img'],"../../../uploads/item-images/",randCode(5)."_","item_img"
    );//End calling function
    
    echo json_encode($res);

?>

