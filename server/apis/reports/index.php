<?php
    include "../../others/config.php";
    check_login_session();
    $pd = $_POST;
    $dateFormat = array('insert_date,purchase_date,assign_date','d-m-Y');

    $customFilterArray = array();
    function setCol($title,$col,$width,$sortData = true,$string = true){
        if($string){
            $sort = '(a, b) =>  { return a.'.$col.'.localeCompare(b.'.$col.')}';
        }else{
            $sort = '(a, b) => a.'.$col.' - b.'.$col.'';
        }//End if condition

        $res =  array(
            'title' => $title,
            'dataIndex' => $col,
            'width' =>  $width.'%',
        );  
        if($sortData){$res['sorter'] = $sort;}
        return $res;
    }//End function

    
    //Reset date variables fro From and To
    if(@$pd['from_date']){$dateFrom = date('Y-m-d',strtotime($pd['from_date']));}
    if(@$pd['from_to']){$dateTo = date('Y-m-d',strtotime($pd['from_to']));}


    include "./includes/job_status/complaint-with-job-status.php";
    include "./includes/list/technicians.php";
    include "./includes/list/items.php";
    include "./includes/list/category.php";

    if($res['status']){
        $res['cols'] = $tableCols;
        $res['values'] = $res['data'];
        $res['customFilterArr'] = $customFilterArray;
        $res['content'] = array('lable' => $label, 'desc' => $desc);
        unset($res['data']);

        if(@$_POST['exportType']){
            $exportType = $_POST['exportType'];
            $mainData = $_POST['requiredData'];

            #If array contain categories data then do not reverse
            if($pd['type'] == 'list' && $pd['list'] == 'categories'){
                $arr = $res['values'];
            }else{
                $arr = array_reverse($res['values']);
            }//End if condition
            
            
            if($exportType == 'pdf'){
                $tableCols = $colNameArrayForExportPdf;
                include "./includes/create_table.php";
                include "./includes/export_type/create_pdf.php";
            }//End if condition

            if($exportType == 'excel'){
                $tableCols = $colNameArrayForExportExcel;
                include "./includes/create_table.php";
                include "./includes/export_type/create_excel.php";
            }//End if condition

        }//End if condition

    }//End if condition

    echo json_encode($res);



?>