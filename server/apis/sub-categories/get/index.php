<?php

    include "../../../others/config.php";
    check_login_session();
    //$res = fetchDataFromDB("SELECT * FROM $sub_categories_tb WHERE created_by = '$user_id'");
    $res = fetchDataFromDB("SELECT * FROM $categories_tb",true,false,false);
    if($res['status']){
        //Adding sub categories into parent category
        foreach($res['data'] as $key => $value){
            $cat_id = $value['id'];
            $sub_res = fetchDataFromDB("SELECT * FROM $sub_categories_tb WHERE category_ref_id = '$cat_id'",false,false,false);
            if($sub_res['status']){
                $res['data'][$key]['sub_cat'] = $sub_res['data'];
            }//End if condition
        }//End foreach
    }//End if condition

    echo json_encode($res);

?>