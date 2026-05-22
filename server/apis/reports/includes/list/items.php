<?php

    if($pd['type'] == 'list' && $pd['list'] == 'items'){
        
        //print_r($pd);
        
        $status = $pd['item_status'];
        $category_id = $pd['category_ref_id'];
        $sub_category_id = $pd['sub_category_ref_id'];

        if($status == 'all'){
            $desc = "All items are listed below";
            $statusCondition = "status != ''";
        }else{
            $desc = "All ".ucfirst($status)." items are listed below";
            $statusCondition = "status = '$status'";
        }//End if condition

        if($category_id != 'all'){
            $descCat = " | Categories";
            $catagoryCondition = "category_ref_id = '$category_id' AND ";
        }else{
            $descCat = "";
            $catagoryCondition = "";
        }//End if condition

        if($sub_category_id != 'all'){
            $descSubCat = " | Sub Categories";
            $subCatagoryCondition = "sub_category_ref_id = '$sub_category_id' AND ";
        }else{
            $descSubCat = "";
            $subCatagoryCondition = "";
        }//End if condition

        $desc = $desc.$descCat.$descSubCat;



        if(@$dateFrom AND @$dateTo){
            $desc .= " | From ".date('d-m-Y',strtotime($dateFrom))." To ".date('d-m-Y',strtotime($dateTo));
            $dateRangeCondition = "STR_TO_DATE(insert_date,'%Y-%m-%d') BETWEEN '$dateFrom' AND '$dateTo' AND ";
        }else{$dateRangeCondition = "";}

        $res = fetchDataFromDB("SELECT * FROM $items_tb WHERE $catagoryCondition $subCatagoryCondition $dateRangeCondition $statusCondition",true,$dateFormat);

        if($res['status']){
            foreach($res['data'] as $key => $value){
                //Set categories and sub categories values
                $cat_id = $value['category_ref_id'];
                $cat_res = fetchDataFromDB("SELECT name FROM $categories_tb WHERE id = '$cat_id'");
                $value['category'] = $cat_res['data'][0]['name'];

                $sub_cat_id = $value['sub_category_ref_id'];
                $sub_res = fetchDataFromDB("SELECT name FROM $sub_categories_tb WHERE id = '$sub_cat_id'");
                $value['sub_category'] = $sub_res['data'][0]['name'];

                $res['data'][$key] = $value;
            }//End foreach
        }//End if condition



        $tableCols = array(
            setCol('Sr','key',5,true,false),
            setCol('Item Name','name',38),
            setCol('Category','category',14),
            setCol('Sub Category','sub_category',17),
            setCol('Insert Date','insert_date',10),
            setCol('Insert Time','insert_time',10)
        );

        $customFilterArray[] = array('label' => 'Item Name', 'value' => 'name');
        $customFilterArray[] = array('label' => 'Catagory Name', 'value' => 'category');
        $customFilterArray[] = array('label' => 'Sub Catagory', 'value' => 'sub_category');
        $customFilterArray[] = array('label' => 'Address', 'value' => 'address');
        $customFilterArray[] = array('label' => 'Insert Date', 'value' => 'insert_date');
        $customFilterArray[] = array('label' => 'Insert Time', 'value' => 'insert_time');

        $colNameArrayForExportPdf = array(
            array('col' => 'key', 'title' => 'Sr', 'width' => 5),
            array('col' => 'name', 'title' => 'Item Name', 'width' => 38),
            array('col' => 'category', 'title' => 'Category', 'width' => 14),
            array('col' => 'sub_category', 'title' => 'Sub Category', 'width' => 17),
            array('col' => 'insert_date', 'title' => 'Insert Date', 'width' => 10),
            array('col' => 'insert_time', 'title' => 'Insert Time', 'width' => 10)
        );
        $colNameArrayForExportExcel = $colNameArrayForExportPdf;

        if($status == 'all'){
            $tableCols[] = setCol('Status','status',6);
            $colNameArrayForExportPdf[] = array('col' => 'status', 'title' => 'Status', 'width' => 6);
        }//End if condition

        $reportName = "Items Report";
        $label = "Status: ".ucfirst($status);

        $fileNamePdf = "items_report.pdf";
        $fileNameExcel = "items_report.xls";
    }//End if condition

?>