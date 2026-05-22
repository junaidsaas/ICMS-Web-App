<?php

    $data = array(
        'header' => "
            <h2 style='margin:0'>Job Received</h2>
            <h3 style='margin:0'>".$_POST['complaint_number']."</h3>
            <h4 style='margin:0'>Item: ".$item."</h4>
        ",
        'body' => '
            <p>Hi '.$adminEmailData['first_name']." ".$adminEmailData['last_name'].',<p/>
            <p>Customer has filed the job form with job number <b>'.$_POST['complaint_number'].'</b>.<p/>
            <p>Please see the attached file for more details.</p>
        ',
        'footer' => 
            $adminEmailData['address'].'<br/>'.
            $adminEmailData['contact_number'].'<br/>
            <a href="'.$mainData['clientCompanyWebLink'].'">'.$mainData['clientCompanyWebDomain'].'</a>
        '
    );

    $receiverArr = array(array('email' => $adminEmailData['email'], 'name' => $adminEmailData['first_name']." ".$adminEmailData['last_name']));
    $content = array(
        'subject' => 'Job No '.$_POST['complaint_number'].' of '.$_POST['name'].'has been received',
        'body' => emailTemplate($data),
        'plaintext' => 'This is the plain text version of the email content'
    );

    $attachment = array(array('path' => $fileWithPath,  'name' => $fileName));
    $emailSenderArr['name'] = $mainData['productName'];
    $emailRes = emailPHPMailer($emailSenderArr,$receiverArr,$content,$SMTPCred,$attachment);
    $res['adminEmailStatus'] = $emailRes;

?>