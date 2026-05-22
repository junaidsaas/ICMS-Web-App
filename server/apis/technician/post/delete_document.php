<?php
    include "../../../others/config.php";
    check_login_session();

    //print_r($_POST);
    $id = $_POST['id'];
    $document_name = $_POST['document_name'];

    $previous_doc = fetchDataFromDB("SELECT documents FROM $technician_tb WHERE id = '$id'");
    $previous_doc = $previous_doc['data'][0]['documents'];

    $previous_doc = explode("=>",$previous_doc);
    foreach($previous_doc as $key => $value){
        if($value == $document_name){
            unlink("../../../uploads/technician-documents/".$document_name);//Delete file
            unset($previous_doc[$key]);//Delete from array
            break;
        }//End if condition
    }//End foreach
    $previous_doc = implode("=>",$previous_doc);
    $res = runQuery("UPDATE $technician_tb SET `documents` = '$previous_doc' WHERE `id` = '$id'",$id);
    echo json_encode($res);



?>