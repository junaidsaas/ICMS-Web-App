<?php
    include "../../others/config.php";

    $trackingNo = $_GET['complaint_or_contact_no'];

    $res = array();
    if(strlen($trackingNo) < 10){
        $res['status'] = false;
        $res['error'] = 'Invalid input, Please type valid tracking number or contact number.';
    }else{

        if(strlen($trackingNo) == 14){
            $type = "track_number";
            $whereCon = "complaint_number = '$trackingNo'";
        }else{
            $type = "contact_number";
            $whereCon = "contact_number = '$trackingNo'";
        }//End if condition
        
        $dateFormat = array('insert_date,purchase_date,assign_date,closed_date,completed_date','d F, Y');
        $data = fetchDataFromDB("SELECT name,complaint_number,assign_date,assign_time,status,completed_date,completed_time,bill_document,closed_date,closed_time,insert_date,insert_time,item_ref_id  FROM $complaint_tb WHERE $whereCon",true,$dateFormat);
        if($data['status']){
            $data = $data['data'];

            $current = array();
            $closed = array();

            //print_r($data);
            foreach($data as $value){
                $value['type'] = $type;
                
                //Get Item
                if($value['item_ref_id'] != 'other'){
                    $item_id = $value['item_ref_id'];
                    $item = fetchDataFromDB("SELECT name FROM $items_tb WHERE id = '$item_id'");
                    $value['item'] = $item['data'][0]['name'];
                }else{
                    $value['item'] = $value['item_ref_id'];
                }//End if condition



                if($value['status'] == 'closed'){
                    $closed[] = $value;
                }else{
                    $current[] = $value;
                }//End if condition
            }//End foreach
            $res['status'] = true;
            $res['data'] = array('closed' => $closed, 'current' => $current);

        }//End if condition
    }//End if condition



    echo json_encode($res);




?>