<?php
    include "../../../others/config.php";
    check_login_session();

    $id = @$_GET['id'];
    if($id && $id != ''){
        $action = 'update';
        $whereCon = "id = '$id'";
    }else{
        $action = 'insert';
        $_POST = addMoreDetails($_POST);
        $whereCon = '';
    }//End if condition
    
    $res = create_SQL_query_by_array($_POST,$sub_categories_tb,$action,array(),$whereCon,true,true);
    echo json_encode($res);

?>
