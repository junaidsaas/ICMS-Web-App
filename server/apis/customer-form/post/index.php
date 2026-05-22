<?php
    error_reporting(0);
    ini_set('max_execution_time', 6000000); //300 seconds = 5 minutes
    include "../../../others/config.php";
    // require_once('../../../plugins/PHPMailer_v5.1/class.phpmailer.php'); //library added in download source
    if(!$_POST){die();}

    $_POST = addMoreDetails($_POST);
    $_POST['status'] = 'received';
    $_POST['complaint_number'] = date('m-d-hms').rand(10,99);
    $mainData = $_POST['requiredData'];
    //print_r($_POST);exit();

    $res = create_SQL_query_by_array($_POST,$complaint_tb,'insert',array('requiredData'),'',true,false);
    if($res['status']){

        #Send Email to admin
        $adminEmailData = fetchDataFromDB("SELECT first_name,last_name,contact_number,email,address FROM $users_tb WHERE role = 'admin'");
        $adminEmailData = $adminEmailData['data'][0];

        //Get City
        $city_id = $_POST['city_ref_id'];
        $city = fetchDataFromDB("SELECT name FROM $cities_tb WHERE id = '$city_id'");
        $city = $city['data'][0]['name'];

        //Get Item
        if($_POST['item_ref_id'] != 'other'){
            $item_id = $_POST['item_ref_id'];
            $item = fetchDataFromDB("SELECT name FROM $items_tb WHERE id = '$item_id'");
            $item = $item['data'][0]['name'];
        }else{
            $item = $_POST['item_ref_id'];
        }//End if condition

        #Create PDF
        include "./1-create-complaint-pdf.php";//$fileWithPath;//$fileName;
        #Send email for Customer
        // include "./2-customer-email.php";
        #Send email for Admin with attachment
        // include "./3-admin-email.php";
        $res['c_number'] = $_POST['complaint_number'];
        $res['insert_datae_time'] = date('d-m-Y',strtotime($_POST['insert_date'])).", ".$_POST['insert_time'];
        $res['item'] = $item;
    }//End if condition
    echo json_encode($res);

?>

