<?php

    if($_POST['email']){
        $data = array(
            'header' => "
                <h2 style='margin:0'>Job Registered</h2>
                <h3 style='margin:0'>".$_POST['complaint_number']."</h3>
                <h4 style='margin:0'>Item: ".$item."</h4>
            ",
            'body' => '
                <p>Hi '.$_POST['name'].',<p/>
                <p>Your complaint has been registered. You can track your complaint by this tracking no <b>'.$_POST['complaint_number'].'</b>.<p/>
                <p><a href="'.$mainData['customerComplaintFormLink'].'/#/complaint-tracker">Click here to track your complaint</a>.</p>
            ',
            'footer' => 
                $adminEmailData['address'].'<br/>'.
                $adminEmailData['contact_number'].'<br/>
                <a href="'.$mainData['clientCompanyWebLink'].'">'.$mainData['clientCompanyWebDomain'].'</a>
            '
        );

        #Send Email to customer
        $receiverArr = array(array('email' => $_POST['email'], 'name' => $_POST['name']));
        $content = array(
            'subject' => 'Job No '.$_POST['complaint_number'].' has been registered successfully',
            'body' => emailTemplate($data),
            'plaintext' => 'This is the plain text version of the email content'
        );
        $emailSenderArr['name'] = $mainData['clientCompanyName'];
        $emailRes = emailPHPMailer($emailSenderArr,$receiverArr,$content,$SMTPCred);
        $res['customerEmailStatus'] = $emailRes;
    }//End if condition
?>