<?php
    include "../../../others/config.php";
    check_login_session();
    // require_once('../../../plugins/PHPMailer_v5.1/class.phpmailer.php'); //library added in download source
    error_reporting(0);
    // print_r($_POST);die();
    $id = $_POST['id'];
    
    if(@$_POST['bill_amount'] && @$_FILES['bill_document']){
        $_POST['status'] = 'closed with bill';
        $_POST['closed_status_desc'] = $_POST['completed_status_desc'];
        $_POST['closed_date'] = $server_date;
        $_POST['closed_time'] = $server_time;
        unset($_POST['completed_status_desc']);
        $closeEmail = true;
        $billReminEmail = false;
    }else{
        if($_POST['status'] === 'completed'){
            if(@$_FILES['bill_document'] OR $_POST['completeType'] === 'billed'){
                $_POST['status'] = 'closed with bill';
                $billReminEmail = false;
            }else{
                $_POST['status'] = 'closed without bill';
                $billReminEmail = true;
            }//End if condition
            $_POST['closed_status_desc'] = $_POST['completed_status_desc'];
            unset($_POST['completed_status_desc']);
            $closeEmail = true;
        }else if($_POST['status'] === 'closed without bill'){
            $_POST['status'] = 'closed with bill';
            $closeEmail = false;
            $billReminEmail = false;
        }else{
            $_POST['status'] = 'completed';
            $closeEmail = false;
            $billReminEmail = true;
        }//End if condition

        $_POST['completed_date'] = $server_date;
        $_POST['completed_time'] = $server_time;
        
        
    }//End if condition

    #If file is already available in db then close status
    if(@$_POST['fileAvail']){
        $_POST['status'] = 'closed';
        $_POST['closed_date'] = $server_date;
        $_POST['closed_time'] = $server_time;
        $closeEmail = true;
        $billReminEmail = false;
    }//End if condition

    if(@$_FILES['bill_document']){
        $billReminEmail = false;
    }//End if condition

    unset($_POST['completeType']);
    // print_r($_POST);
    // print_r($_FILES);
    // exit();

    $res = postDataWithFile(
        $_POST,$complaint_tb,'update',array('fileAvail','c_number','item','requiredData'),"id = '$id'",$id,
        @$_FILES['bill_document'],"../../../uploads/bill-documents/",$id."_".randCode(5)."_","bill_document"
    );//End calling function
    


    $mainData = json_decode(@$_POST['requiredData'],true);
    #Send Email to admin
    $adminEmailData = fetchDataFromDB("SELECT first_name,last_name,contact_number,email,address FROM $users_tb WHERE role = 'admin'");
    $adminEmailData = $adminEmailData['data'][0];

    // if($billReminEmail){
    if(false){

        $data = array(
            'header' => "
                <h2 style='margin:0'>Bill Reminder</h2>
                <h3 style='margin:0'>".$_POST['c_number']."</h3>
                <h4 style='margin:0'>Item: ".$_POST['item']."</h4>
            ",
            'body' => '
                <p>Hi '.$adminEmailData['first_name']." ".$adminEmailData['last_name'].',<p/>
                <p>This is a reminder email to create a bill for job no. <b>'.$_POST['c_number'].'</b>.<p/>
            ',
            'footer' => 
                $adminEmailData['address'].'<br/>'.
                $adminEmailData['contact_number'].'<br/>
                <a href="'.$mainData['clientCompanyWebLink'].'">'.$mainData['clientCompanyWebDomain'].'</a>
            '
        );

        #Send Email for bill reminder
        $receiverArr = array(array('email' => $adminEmailData['email'], 'name' => $adminEmailData['first_name']." ".$adminEmailData['last_name']));
        $content = array(
            'subject' => 'Bill reminder for job No '.$_POST['c_number'],
            'body' => emailTemplate($data),
            'plaintext' => 'This is the plain text version of the email content'
        );
        $emailSenderArr['name'] = $mainData['clientCompanyName'];
        // $emailRes = emailPHPMailer($emailSenderArr,$receiverArr,$content,$SMTPCred);
        // $res['BillReminderEmailStatus'] = $emailRes;
        $res['BillReminderEmailStatus'] = false;
    }//End if condition

    if($closeEmail){
    // if(false){

        $data = array(
            'header' => "
                <h2 style='margin:0'>Job Closed</h2>
                <h3 style='margin:0'>".$_POST['c_number']."</h3>
                <h4 style='margin:0'>Item: ".$_POST['item']."</h4>
            ",
            'body' => '
                <p>Hi '.$adminEmailData['first_name']." ".$adminEmailData['last_name'].',<p/>
                <p>This is to inform you that job no. <b>'.$_POST['c_number'].'</b> has been closed with bill amount <b>'.number_format($_POST['bill_amount'],2).'</b>.<p/>
            ',
            'footer' => 
                $adminEmailData['address'].'<br/>'.
                $adminEmailData['contact_number'].'<br/>
                <a href="'.$mainData['clientCompanyWebLink'].'">'.$mainData['clientCompanyWebDomain'].'</a>
            '
        );

        #Get bill document
        $bill_document = fetchDataFromDB("SELECT bill_document FROM $complaint_tb WHERE id = '$id'");
        $bill_document = $bill_document['data'][0]['bill_document'];
        if($bill_document){
            $attachment = array(array('path' => "../../../uploads/bill-documents/".$bill_document,  'name' => $bill_document));
        }else{
            $attachment = false;
        }//End if condition
        
        #Send Email for close
        $receiverArr = array(array('email' => $adminEmailData['email'], 'name' => $adminEmailData['first_name']." ".$adminEmailData['last_name']));
        $content = array(
            'subject' => 'Close job No '.$_POST['c_number'],
            'body' => emailTemplate($data),
            'plaintext' => 'This is the plain text version of the email content'
        );
        $emailSenderArr['name'] = $mainData['productName'];
        // $emailRes = emailPHPMailer($emailSenderArr,$receiverArr,$content,$SMTPCred,$attachment);
        // $res['closeComplaintEmailStatus'] = $emailRes;
        $res['closeComplaintEmailStatus'] = false;
    }//End if condition

    $res['data']['setStatus'] = $_POST['status'];
    if($_POST['status'] === 'closed with bill'){$res['data']['setStatus'] = 'Closed (Billed)';}
    if($_POST['status'] === 'closed without bill'){$res['data']['setStatus'] = 'Closed (Unbilled)';}
    echo json_encode($res);
?>

