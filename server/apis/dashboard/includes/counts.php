<?php

    $complaintsStatusArr;

    #Jobs count--------------------------------------------//
    $complaintsCount = array();
    $totalComplaints = 0;
    foreach($complaintsStatusArr as $statusVal){
        $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $complaint_tb WHERE status = '$statusVal'");
        $data = (int) $data['data'][0]['count'];
        $complaintsCount[] = array('name' => ucfirst($statusVal), 'count' => $data);
        $totalComplaints = ($totalComplaints + $data); 
    }//End foreach
    $complaintsCount[] = array('name' => 'Total Jobs', 'count' => $totalComplaints);
    //print_r($complaintsCount);
    //------------------------------------------------------------//

    #Technicians count--------------------------------------------//
    $statusArr = array('active','inactive','deleted');
    $technicianCount = array();
    $totalTechnician = 0;
    foreach($statusArr as $statusVal){
        $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $technician_tb WHERE status = '$statusVal'");
        $data = (int) $data['data'][0]['count'];
        $technicianCount[] = array('name' => ucfirst($statusVal), 'count' => $data);
        $totalTechnician = ($totalTechnician + $data); 
    }//End foreach
    $technicianCount[] = array('name' => 'Total Technicians', 'count' => $totalTechnician);
    //------------------------------------------------------------//

    #Category count--------------------------------------------//
    $categoryCount = array();
    $totalCategories = 0;

    $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $categories_tb");
    $data = (int) $data['data'][0]['count'];
    $categoryCount[] = array('name' => 'Main Categories', 'count' => $data);
    $totalCategories = ($totalCategories + $data);

    $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $sub_categories_tb");
    $data = (int) $data['data'][0]['count'];
    $categoryCount[] = array('name' => 'Sub Categories', 'count' => $data);
    $totalCategories = ($totalCategories + $data); 

    $categoryCount[] = array('name' => 'Total Categories', 'count' => $totalCategories);
    //------------------------------------------------------------//

    #Items count--------------------------------------------//
    $statusArr = array('active','inactive','deleted');
    $itemCount = array();
    $totalItems = 0;
    foreach($statusArr as $statusVal){
        $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $items_tb WHERE status = '$statusVal'");
        $data = (int) $data['data'][0]['count'];
        $itemCount[] = array('name' => ucfirst($statusVal), 'count' => $data);
        $totalItems = ($totalItems + $data); 
    }//End foreach
    $itemCount[] = array('name' => 'Total Items', 'count' => $totalItems);
    //------------------------------------------------------------//

    $resCount = array(
        'complaints' => $complaintsCount,
        'technicians' => $technicianCount,
        'categories' => $categoryCount,
        'items' => $itemCount,
    );

?>