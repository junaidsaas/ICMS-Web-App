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
        $_POST['status'] = 'active';
    }//End if condition

    $res = postDataWithFile(
        $_POST,$technician_tb,$action,array(),$whereCon,$id,
        @$_FILES['profile_image'],"../../../uploads/technician-profile-images/",randCode(5)."_","profile_image"
    );//End calling function

    //If data posted successfully then upload document files if available
    if($res['status']){
        $record_id = $res['id'];
        //First remove technician profile image if available or not
        unset($_FILES['profile_image']);

        if(sizeof($_FILES) > 0){

            $document_names = array();
            foreach($_FILES as $key => $value){
                //print_r($value[$key]);
                $file_res = fileUpload($value,"../../../uploads/technician-documents/",$record_id."_".randCode(2)."_");
                //If file successfully uploaded then get file name for update in Database
                if($file_res['status']){
                    $document_names[] = $file_res['fileName'];
                }//End if condition
            }//End if condition

            //print_r($document_names);
            $document_names = implode("=>",$document_names);

            //If previous document are available then get and concate 
            $previous_doc = fetchDataFromDB("SELECT documents FROM $technician_tb WHERE id = '$record_id'");
            $previous_doc = $previous_doc['data'][0]['documents'];
            if($previous_doc){$document_names = $previous_doc."=>".$document_names;}
            
            $res['document_res'] = runQuery("UPDATE $technician_tb SET `documents` = '$document_names' WHERE `id` = '$record_id'");
        }//End if condition
    }//End if condition


    echo json_encode($res);

?>

