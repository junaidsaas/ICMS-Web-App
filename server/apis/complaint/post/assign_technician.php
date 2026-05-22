<?php
    include "../../../others/config.php";
    check_login_session();
    // require_once('../../../plugins/PHPMailer_v5.1/class.phpmailer.php'); //library added in download source

    $_POST['status'] = 'work in progress';
    $_POST['assign_date'] = $server_date;
    $_POST['assign_time'] = $server_time;
    //print_r($_POST);exit();

    $id = $_POST['id'];
    $res = create_SQL_query_by_array($_POST,$complaint_tb,'update',array('c_number','item','requiredData'),"id = '$id'",true,$id);
    if($res['status']){

        $technician_id = $_POST['technician_ref_id'];
        //Get Technician name
        $technician = fetchDataFromDB("SELECT name,email FROM $technician_tb WHERE id = '$technician_id'");
        $technician = $technician['data'][0];

        if($technician['email']){
            
            $mainData  = $_POST['requiredData'];
            
            #Send Email to admin
            $adminEmailData = fetchDataFromDB("SELECT first_name,last_name,contact_number,email,address FROM $users_tb WHERE role = 'admin'");
            $adminEmailData = $adminEmailData['data'][0];

            $data = array(
                'header' => "
                    <h2 style='margin:0'>Assigned Job</h2>
                    <h3 style='margin:0'>".$_POST['c_number']."</h3>
                    <h4 style='margin:0'>Item: ".$_POST['item']."</h4>
                ",
                'body' => '
                    <p>Hi '.$technician['name'].',<p/>
                    <p>Your are assigned to Job no. <b>'.$_POST['c_number'].'</b>.<p/>
                ',
                'footer' => 
                    $adminEmailData['address'].'<br/>'.
                    $adminEmailData['contact_number'].'<br/>
                    <a href="'.$mainData['clientCompanyWebLink'].'">'.$mainData['clientCompanyWebDomain'].'</a>
                '
            );

            #Send Email to technician
            $receiverArr = array(array('email' => $technician['email'], 'name' => $technician['name']));
            $content = array(
                'subject' => 'You are assigned for Job No '.$_POST['c_number'],
                'body' => emailTemplate($data),
                'plaintext' => 'This is the plain text version of the email content'
            );
            $emailSenderArr['name'] = $mainData['clientCompanyName'];
            // $emailRes = emailPHPMailer($emailSenderArr,$receiverArr,$content,$SMTPCred);
            // $res['technicianEmailStatus'] = $emailRes;
            $res['technicianEmailStatus'] = false;
        }//End if condition



    }//End if condition
    echo json_encode($res);
?>

