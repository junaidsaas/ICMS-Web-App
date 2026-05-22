<?php
    include "../../others/config.php";
    ini_set('max_execution_time', 6000000); //300 seconds = 5 minutes
    // require_once('../../plugins/PHPMailer_v5.1/class.phpmailer.php'); //library added in download source
    
    $email = $_POST['email'];
    $res = fetchDataFromDB("SELECT first_name,last_name,password,email FROM $users_tb WHERE email = '$email'");
    if($res['status']){
        $res = $res['data'][0];
        $mainData = $_POST['requiredData'];
        #Send Email to admin
        $adminEmailData = fetchDataFromDB("SELECT contact_number,address FROM $users_tb WHERE role = 'admin'");
        $adminEmailData = $adminEmailData['data'][0];

        $data = array(
            'header' => "
                <h2 style='margin:0'>Forget Password</h2>
            ",
            'body' => '
                <p>Hi '.$res['first_name']." ".$res['last_name'].',<p/>
                <p>Your password is <b>'.$res['password'].'</b>.<p/>
            ',
            'footer' => 
                $adminEmailData['address'].'<br/>'.
                $adminEmailData['contact_number'].'<br/>
                <a href="'.$mainData['clientCompanyWebLink'].'">'.$mainData['clientCompanyWebDomain'].'</a>
            '
        );
        $receiverArr = array(array('email' => $res['email'], 'name' => $res['first_name']." ".$res['last_name']));
        $content = array(
            'subject' => 'Forget password',
            'body' => emailTemplate($data),
            'plaintext' => 'This is the plain text version of the email content'
        );
        $emailSenderArr['name'] = $mainData['productName'];
        // $res = emailPHPMailer($emailSenderArr,$receiverArr,$content,$SMTPCred);
        $res = array('status' => true);
        if($res['status']){
            $res['title'] = 'Email sent!';
            $res['msg'] = 'Please check your inbox.';
        }//End if condition

    }//End if condition


    echo json_encode($res);



?>