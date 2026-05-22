<?php
    //Creating PDF --------------------------------------------------------------------//
    require_once '../../plugins/mpdf-8.0.0/vendor/autoload.php';
    $mpdf = new \Mpdf\Mpdf(['mode' => 'utf-8', 'format' => 'A4-L', 'setAutoTopMargin' => 'stretch', 'setAutoBottomMargin' => 'false']);
    $mpdf->SetHTMLHeader($header);
    $mpdf->SetHTMLFooter($footer);
    $mpdf->WriteHTML($html);
    $mpdf->Output("../../reports/pdf/".$fileNamePdf);
    //-----------------------------------------------------------------------------------//
    $res = array('status' => true);
    $res = array(
        'status' => true, 
        'path' => $domainPath."/reports/pdf/".$fileNamePdf, 
        'fileName' => $fileNamePdf
    );

?>