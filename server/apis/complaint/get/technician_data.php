<?php
    include "../../../others/config.php";
    check_login_session();
    $res = fetchDataFromDB("SELECT id,name,profile_image,contact_number,email,address FROM $technician_tb WHERE status = 'active'");

    if($res['status']){

        foreach($res['data'] as $key => $value){
            if(@$value['profile_image']){
                $value['db_image'] = $domainPath."/uploads/technician-profile-images/".$value['profile_image'];
            }//End if condition

            if(!@$value['email']){
                $value['email'] = 'Not Available';
            }//End if condition

            $res['data'][$key] = $value;
        }//End foreach

    }//End if condition

    echo json_encode($res);

?>