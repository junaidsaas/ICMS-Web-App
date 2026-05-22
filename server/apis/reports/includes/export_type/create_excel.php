<?php
    //Export in Excel =================================================================//
    saveFile($fileNameExcel,$html,"../../reports/excel/");
    $res = array(
        'status' => true,
        'path' => $domainPath."/reports/excel/".$fileNameExcel, 
        'fileName' => $fileNameExcel
    );
?>