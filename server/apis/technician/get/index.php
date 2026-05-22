<?php
    include "../../../others/config.php";
    check_login_session();
    $id = $_GET['id'];
    $res = fetchDataFromDB("SELECT * FROM $technician_tb WHERE id = '$id'");

    if($res['status']){
        $res['data'] = $res['data'][0];
        if(@$res['data']['profile_image']){
            $res['data']['db_image'] = $domainPath."/uploads/technician-profile-images/".$res['data']['profile_image'];
        }//End if condition

        //Getting documents with path
        if($res['data']['documents']){
            $documents = explode("=>",$res['data']['documents']);
            $real_documents = array();
            foreach($documents as $value){
                if($value){
                    $real_documents[] = array(
                        'docName' => $value,
                        'link' => $domainPath."/uploads/technician-documents/".$value
                    );
                }//End if concition
            }//End foreach
            $res['data']['documents'] = $real_documents;
        }//End if condition

    }//End if condition

    echo json_encode($res);

?>