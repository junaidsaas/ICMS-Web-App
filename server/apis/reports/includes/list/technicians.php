<?php

    if($pd['type'] == 'list' && $pd['list'] == 'technician'){
        $status = $pd['technician_status'];
        
        if($status == 'all'){
            $desc = "All technicians are listed below";
            $statusCondition = "status != ''";
        }else{
            $desc = "All ".ucfirst($status)." technicians are listed below";
            $statusCondition = "status = '$status'";
        }//End if condition

        if(@$dateFrom AND @$dateTo){
            $desc .= " From ".date('d-m-Y',strtotime($dateFrom))." To ".date('d-m-Y',strtotime($dateTo));
            $dateRangeCondition = "STR_TO_DATE(insert_date,'%Y-%m-%d') BETWEEN '$dateFrom' AND '$dateTo' AND ";
        }else{$dateRangeCondition = "";}

        $res = fetchDataFromDB("SELECT * FROM $technician_tb WHERE $dateRangeCondition $statusCondition",true,$dateFormat);

        $tableCols = array(
            setCol('Sr','key',5,true,false),
            setCol('Technician Name','name',20),
            setCol('Contact No.','contact_number',10),
            setCol('Email','email',18),
            setCol('Address','address',20),
            setCol('Insert Date','insert_date',10),
            setCol('Insert Time','insert_time',10)
        );

        $customFilterArray[] = array('label' => 'Technician Name', 'value' => 'name');
        $customFilterArray[] = array('label' => 'Contact No.', 'value' => 'contact_number');
        $customFilterArray[] = array('label' => 'Email', 'value' => 'email');
        $customFilterArray[] = array('label' => 'Address', 'value' => 'address');
        $customFilterArray[] = array('label' => 'Insert Date', 'value' => 'insert_date');
        $customFilterArray[] = array('label' => 'Insert Time', 'value' => 'insert_time');

        $colNameArrayForExportPdf = array(
            array('col' => 'key', 'title' => 'Sr', 'width' => 5),
            array('col' => 'name', 'title' => 'Technician Name', 'width' => 20),
            array('col' => 'contact_number', 'title' => 'Contact No.', 'width' => 10),
            array('col' => 'email', 'title' => 'Email', 'width' => 18),
            array('col' => 'address', 'title' => 'Address', 'width' => 20),
            array('col' => 'insert_date', 'title' => 'Insert Date', 'width' => 10),
            array('col' => 'insert_time', 'title' => 'Insert Time', 'width' => 10)
        );
        $colNameArrayForExportExcel = $colNameArrayForExportPdf;

        if($status == 'all'){
            $tableCols[] = setCol('Status','status',8);
            $colNameArrayForExportPdf[] = array('col' => 'status', 'title' => 'Status', 'width' => 8);
        }//End if condition

        $reportName = "Technicians Report";
        $label = "Status: ".ucfirst($status);

        $fileNamePdf = "technicians_report.pdf";
        $fileNameExcel = "technicians_report.xls";
    }//End if condition

?>