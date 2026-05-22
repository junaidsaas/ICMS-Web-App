<?php

    if($pd['type'] == 'list' && $pd['list'] == 'categories'){
        
        //print_r($pd);
        
        $category_id = $pd['category_ref_id'];

        if($category_id == 'all'){
            $desc = "All categories are listed below";
            $idCondition = "id != ''";
        }else{
            $desc = "Category are listed below";
            $idCondition = "id = '$category_id'";
        }//End if condition

        if(@$dateFrom AND @$dateTo){
            $desc .= " | From ".date('d-m-Y',strtotime($dateFrom))." To ".date('d-m-Y',strtotime($dateTo));
            $dateRangeCondition = "STR_TO_DATE(insert_date,'%Y-%m-%d') BETWEEN '$dateFrom' AND '$dateTo' AND ";
        }else{$dateRangeCondition = "";}

        $res = fetchDataFromDB("SELECT * FROM $categories_tb WHERE $dateRangeCondition $idCondition",true,$dateFormat);

        if($res['status']){
            $temp = array();
            $i = 1;
            foreach($res['data'] as $key => $value){
                $cat_id = $value['id'];
                
                $temp_inner = array();
                $temp_inner['key'] = $i;
                $temp_inner['name'] = "➠ ".$value['name'];
                $temp_inner['sub_name'] = '-';
                $temp_inner['description'] = $value['description'];
                $temp_inner['insert_date'] = $value['insert_date'];
                $temp_inner['insert_time'] = $value['insert_time'];
                $temp[] = $temp_inner;

                //Set sub categories values
                $sub_cat_res = fetchDataFromDB("SELECT * FROM $sub_categories_tb WHERE category_ref_id = '$cat_id'",true,$dateFormat);
                if($sub_cat_res['status']){
                    foreach($sub_cat_res['data'] as $subCatValue){
                        $i++;
                        $temp_inner = array();
                        $temp_inner['key'] = $i;
                        $temp_inner['name'] = '-';
                        $temp_inner['sub_name'] = "➥ ".$subCatValue['name'];
                        $temp_inner['description'] = '-';
                        $temp_inner['insert_date'] = $subCatValue['insert_date'];
                        $temp_inner['insert_time'] = $subCatValue['insert_time'];
                        $temp[] = $temp_inner;
                    }//End foreach
                }//End if condition
                $i++;
            }//End foreach
            $res['data'] = $temp;
        }//End if condition

        $tableCols = array(
            setCol('Sr','key',5,true,false),
            setCol('Catagory Name','name',23,false),
            setCol('Sub Catagory Name','sub_name',23,false),
            setCol('Description','description',29,false),
            setCol('Insert Date','insert_date',10,false),
            setCol('Insert Time','insert_time',10,false)
        );

        $customFilterArray[] = array('label' => 'Catagory Name', 'value' => 'name');
        $customFilterArray[] = array('label' => 'Sub Catagory Name', 'value' => 'sub_name');
        $customFilterArray[] = array('label' => 'Address', 'value' => 'address');
        $customFilterArray[] = array('label' => 'Description', 'value' => 'description');
        $customFilterArray[] = array('label' => 'Insert Date', 'value' => 'insert_date');
        $customFilterArray[] = array('label' => 'Insert Time', 'value' => 'insert_time');

        $colNameArrayForExportPdf = array(
            array('col' => 'key', 'title' => 'Sr', 'width' => 5),
            array('col' => 'name', 'title' => 'Catagory Name', 'width' => 23),
            array('col' => 'sub_name', 'title' => 'Sub Catagory Name', 'width' => 23),
            array('col' => 'description', 'title' => 'Description', 'width' => 29),
            array('col' => 'insert_date', 'title' => 'Insert Date', 'width' => 10),
            array('col' => 'insert_time', 'title' => 'Insert Time', 'width' => 10)
        );
        $colNameArrayForExportExcel = $colNameArrayForExportPdf;


        $reportName = "Categories Report";
        $label = "List of Categories";

        $fileNamePdf = "categories_report.pdf";
        $fileNameExcel = "categories_report.xls";
    }//End if condition

?>