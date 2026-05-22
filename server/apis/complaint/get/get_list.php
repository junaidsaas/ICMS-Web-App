<?php
    error_reporting(0);
    include "../../../others/config.php";
    check_login_session();

    $dateFormat = array('insert_date,purchase_date,assign_date','d-m-Y');
    $possibleStatus = array('received','work in progress','completed','closed with bill','closed without bill','trash');
    $response = array('data' => array());
    foreach($possibleStatus as $value){
        
        $res = fetchDataFromDB("SELECT * FROM $complaint_tb WHERE status = '$value'",true,$dateFormat);

        $value = str_replace(' ', '_', $value);
        if($res['status']){
            
            //Modify some column e.g. purchase data, city, item etc
            foreach($res['data'] as $key => $sap_value){

                if(!$sap_value['email']){
                    $res['data'][$key]['email'] = "-";
                }//End if condition

                if(!$sap_value['purchase_date']){
                    $res['data'][$key]['purchase_date'] = "-";
                }//End if condition

                if(@$sap_value['bill_document']){
                    $res['data'][$key]['bill_document'] = $domainPath."/uploads/bill-documents/".$sap_value['bill_document'];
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
                
                //Get Technician name
                $technician_id = $sap_value['technician_ref_id'];
                $technician = fetchDataFromDB("SELECT name,profile_image FROM $technician_tb WHERE id = '$technician_id'");
                $technician = $technician['data'][0];
                $res['data'][$key]['technician'] = $technician['name'];
                if(@$technician['profile_image']){
                    $res['data'][$key]['technician_img'] = $domainPath."/uploads/technician-profile-images/".$technician['profile_image'];
                }//End if condition


                //Adding Key
                $res['data'][$key]['key'] = ($key+1);
            }//End foreach

            $response['data'][$value] = $res['data'];
        }else{
            $response['data'][$value] = array();
        }//End if condition

    }//End foreach
    $response['status'] = true;

    echo json_encode($response);

?>
