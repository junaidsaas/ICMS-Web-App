<?php
    include "../../../others/config.php";
    check_login_session();
    $dateFormat = array('insert_date,purchase_date','d-m-Y');
    $res = fetchDataFromDB("SELECT * FROM $complaint_tb WHERE status = 'received'",true,$dateFormat);

    if($res['status']){
        foreach($res['data'] as $key => $sap_value){

            if(!$sap_value['email']){
                $res['data'][$key]['email'] = "-";
            }//End if condition

            if(!$sap_value['purchase_date']){
                $res['data'][$key]['purchase_date'] = "-";
            }//End if condition

            //Get City
            $city_id = $sap_value['city_ref_id'];
            $city = fetchDataFromDB("SELECT name FROM $cities_tb WHERE id = '$city_id'");
            $city = $city['data'][0]['name'];
            $res['data'][$key]['city'] = $city;

            //Get Item
            if($sap_value['item_ref_id'] != 'other'){
                $item_id = $sap_value['item_ref_id'];
                $item = fetchDataFromDB("SELECT name,item_img FROM $items_tb WHERE id = '$item_id'");
                $item = $item['data'][0];
                $res['data'][$key]['item'] = $item['name'];
                if(@$item['item_img']){
                    $res['data'][$key]['item_img'] = $domainPath."/uploads/item-images/".$item['item_img'];
                }//End if condition
            }else{
                $res['data'][$key]['item'] = $sap_value['item_ref_id'];
            }//End if condition

            

        }//End foreach
    }//End if condition

    echo json_encode($res);
?>