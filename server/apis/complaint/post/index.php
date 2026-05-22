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
        $_POST = addMoreDetails($_POST);
        $whereCon = '';
        $_POST['status'] = 'received';
        $_POST['complaint_number'] = date('m-d-hms').rand(10,99);
    }//End if condition

    $res = create_SQL_query_by_array($_POST,$complaint_tb,$action,array(),$whereCon,true,$id);
    echo json_encode($res);

?>

