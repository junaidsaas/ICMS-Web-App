<?php
    $html = '
        <html>
            <head>
                <title>Reporting</title>
                <link href="'.$clientPath.'/css/util.css?l=er" rel="stylesheet" type="text/css"/>
                <link href="'.$clientPath.'/css/reports.css?l=er" rel="stylesheet" type="text/css"/>
                <style>
                    td{
                        padding:5px
                    }
                </style>
            </head>
            <body>
                <table border="1" width="100%" class="table">
                    <tr>
                        <td>
                            <b>Customer Name:</b>
                            <p>'.$_POST['name'].'</p>
                        </td>
                        <td>
                            <b>Contact Number:</b>
                            <p>'.$_POST['contact_number'].'</p>
                        </td>
                        <td>
                            <b>Email:</b>
                            <p>'.$_POST['email'].'</p>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>Address:</b>
                            <p>'.$_POST['address'].'</p>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>City:</b>
                            <p>'.$city.'</p>
                        </td>
                        <td>
                            <b>Purchase Date:</b>
                            <p>'.($_POST['purchase_date'] ? date('d-m-Y',strtotime($_POST['purchase_date'])) : '').'</p>
                        </td>
                        <td>
                            <b>Item:</b>
                            <p>'.$item.'</p>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>Description:</b>
                            <p>'.$_POST['description'].'</p>
                        </td>
                    </tr>
                </table>
            </body>
        </html>
    ';
    
    $header = "
        <table class='headerTable' style='margin-bottom:-20px' border='0' width='100%'>
            <tr>
                <td width='50%'>
                    <h2>Job Form</h2>
                    <h3>".$_POST['name']."</h3>
                    <h3>".$_POST['complaint_number']."</h3>
                    <p>".date('d-m-Y',strtotime($_POST['insert_date'])).", ".$_POST['insert_time']."</p>
                </td>
                <td width='50%' style='text-align:right'>
                    <img width='150px' src='".$clientPath."/image/".$mainData['clientCompanyLogo']."'/>
                </td>
            </tr>
        </table>
    ";
        
    $footer = '
        <hr/>
        <table width="100%" border="0" style="font-size:12px">
            <tr>
                <td width="50%" >'.$mainData['productName'].' | '.$mainData['brandName'].'</td>
                <td width="50%" style="text-align: right;"><i>'.date("d-M-Y", strtotime($server_date)).', '.$server_time.'</i> | Page {PAGENO} of {nbpg}</td>
            </tr>
        </table>
    ';


    $fileNamePdf = $_POST['complaint_number'].".pdf";
    //Creating PDF --------------------------------------------------------------------//
    require_once '../../../plugins/mpdf-8.0.0/vendor/autoload.php';
    $mpdf = new \Mpdf\Mpdf(['mode' => 'utf-8', 'format' => 'A4', 'setAutoTopMargin' => 'stretch', 'setAutoBottomMargin' => 'false']);
    $mpdf->SetHTMLHeader($header);
    $mpdf->SetHTMLFooter($footer);
    $mpdf->WriteHTML($html);
    $mpdf->Output("../../../customer_forms/".$fileNamePdf);
    //-----------------------------------------------------------------------------------//

    $fileWithPath = "../../../customer_forms/".$fileNamePdf;
    $fileName = $fileNamePdf;

?>