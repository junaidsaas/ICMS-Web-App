<?php

    if($pd['type'] == 'status'){
        $status = $pd['status'];


        if($status == 'all'){
            $desc = "All jobs are listed below";
            $statusCondition = "status != ''";
        }else{
            $desc = "All ".ucfirst($status)." jobs are listed below";
            $statusCondition = "status = '$status'";
        }
        
        if(@$dateFrom AND @$dateTo){
            $desc .= " From ".date('d-m-Y',strtotime($dateFrom))." To ".date('d-m-Y',strtotime($dateTo));
            $dateRangeCondition = "STR_TO_DATE(insert_date,'%Y-%m-%d') BETWEEN '$dateFrom' AND '$dateTo' AND ";
        }else{$dateRangeCondition = "";}
        $res = fetchDataFromDB("SELECT * FROM $complaint_tb WHERE $dateRangeCondition $statusCondition",true,$dateFormat);

        #Add other values by ref ids
        if($res['status']){
            foreach($res['data'] as $key => $sap_value){
                //Get City
                $city_id = $sap_value['city_ref_id'];
                $city = fetchDataFromDB("SELECT name FROM $cities_tb WHERE id = '$city_id'");
                $city = $city['data'][0]['name'];
                $res['data'][$key]['city'] = $city;

                //Get Item
                if($sap_value['item_ref_id'] !== 'other'){
                    $item_id = $sap_value['item_ref_id'];
                    $item = fetchDataFromDB("SELECT name FROM $items_tb WHERE id = '$item_id'");
                    $item = $item['data'][0]['name'];
                    $res['data'][$key]['item'] = $item;
                }else{
                    $res['data'][$key]['item'] = $sap_value['item_ref_id'];
                }//End if condition

                //Get Technician name
                $technician_id = $sap_value['technician_ref_id'];
                $technician = fetchDataFromDB("SELECT name FROM $technician_tb WHERE id = '$technician_id'");
                $technician = @$technician['data'][0]['name'];
                $res['data'][$key]['technician'] = $technician;
            }//End foreach
        }//End  if condition



        $tableCols = array(
            setCol('Sr','key',4,true,false),
            setCol('Date','insert_date',9),
            setCol('Job No.','complaint_number',11),
            setCol('Customer Name','name',17),
            setCol('Contact Number','contact_number',12),
            setCol('Email','email',14),
            setCol('Technician','technician',12),
            setCol('City','city',8),
            setCol('DOP','purchase_date',8)
        );
 
        $customFilterArray[] = array('label' => 'Date', 'value' => 'insert_date');
        $customFilterArray[] = array('label' => 'Job No.', 'value' => 'complaint_number');
        $customFilterArray[] = array('label' => 'Customer Name', 'value' => 'name');
        $customFilterArray[] = array('label' => 'Contact Number', 'value' => 'contact_number');
        $customFilterArray[] = array('label' => 'Email', 'value' => 'email');
        $customFilterArray[] = array('label' => 'Item Name', 'value' => 'item');
        $customFilterArray[] = array('label' => 'Technician', 'value' => 'technician');
        $customFilterArray[] = array('label' => 'Address', 'value' => 'address');
        $customFilterArray[] = array('label' => 'City', 'value' => 'city');
        $customFilterArray[] = array('label' => 'DOP', 'value' => 'purchase_date');

        $colNameArrayForExportPdf = array(
            array('col' => 'key', 'title' => 'Sr', 'width' => 4),
            array('col' => 'insert_date', 'title' => 'Date', 'width' => 7),
            array('col' => 'complaint_number', 'title' => 'Job No.', 'width' => 9),
            array('col' => 'name', 'title' => 'Customer Name', 'width' => 15),
            array('col' => 'contact_number', 'title' => 'Contact No.', 'width' => 9),
            array('col' => 'email', 'title' => 'Email', 'width' => 17),
            array('col' => 'technician', 'title' => 'Technician', 'width' => 15),
            array('col' => 'city', 'title' => 'City', 'width' => 8),
            array('col' => 'purchase_date', 'title' => 'DOP', 'width' => 7)
        );

        $colNameArrayForExportExcel = array_merge($colNameArrayForExportPdf,array(
            array('col' => 'address', 'title' => 'Address'),
            array('col' => 'item', 'title' => 'Item Name'),
            array('col' => 'description', 'title' => 'Job Desc'),
            array('col' => 'assign_date', 'title' => 'Technician Assign Date'),
            array('col' => 'assign_time', 'title' => 'Technician Assign Time'),
            array('col' => 'technician_note', 'title' => 'Technician Remarks'),
            array('col' => 'completed_status_desc', 'title' => 'Job Complete Desc'),
            array('col' => 'closed_status_desc', 'title' => 'Job Closed Desc'),
            array('col' => 'bill_amount', 'title' => 'Bill Amount'),
            array('col' => 'payment_desc', 'title' => 'Payment Desc'),
            array('col' => 'status', 'title' => 'Status')
        ));

        if($status == 'all'){
            $tableCols[] = setCol('Status','status',5);
            $colNameArrayForExportPdf[] = array('col' => 'status', 'title' => 'Status', 'width' => 9);
        }//End if condition

        if($status == 'closed'){
            $tableCols[8] = setCol('Paid','bill_amount',5);
            $colNameArrayForExportPdf[8] = array('col' => 'bill_amount', 'title' => 'Bill Amount', 'width' => 8);
        }//End if condition

        
        $reportName = "Jobs Report";
        $label = "Job Status: ".ucfirst($status);

        $fileNamePdf = "complaints_report.pdf";
        $fileNameExcel = "complaints_report.xls";
    }//End if condition

?>