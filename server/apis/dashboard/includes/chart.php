<?php
    #Create xAxix    
    $xAsix = array();
    $TotalDaysOfCurrentMonth = date('t');
    for($i = 0; $i < $TotalDaysOfCurrentMonth; $i++){
        $createPerDayDate = date('Y-m')."-".($i+1);
        $xAsix[] = date('Y-m-d',strtotime($createPerDayDate));
    }//End foreach
    $dateFrom = date('Y-m-d',strtotime(reset($xAsix)));//First date of current month
    $dateTo = date('Y-m-d',strtotime(end($xAsix)));//Last date of current month
    //print_r($xAsix);

    #Set series with status
    $statusArr = $complaintsStatusArr;
    $series = array(
        $statusArr[0] => array(),
        $statusArr[1] => array(),
        $statusArr[2] => array(),
        $statusArr[3] => array()
    );

    $incresePerDay = array();

    #Get count of status data for series
    foreach($xAsix as $value){
        foreach($statusArr as $statusVal){
            $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $complaint_tb WHERE status = '$statusVal' AND insert_date = '$value'");
            $data = (int) $data['data'][0]['count'];
            $series[$statusVal][] = $data;
        }//End foeach

        $data = fetchDataFromDB("SELECT COUNT(id) AS count FROM $complaint_tb WHERE insert_date = '$value'");
        $data = (int) $data['data'][0]['count'];

        $incresePerDay[] = @$incresePerDay[sizeof($incresePerDay)-1] + $data;
        //$incresePerDay[] = $data;

    }//End function

    #Change date format of xAsiz for show in chart
    foreach($xAsix as $key => $value){
        $value = date('d F Y', strtotime($value));
        $xAsix[$key] = $value;
    }//End foreach

    $resChart = array(
        'xAxis' => $xAsix,
        'series' => array(
            array('name' => ucfirst($statusArr[0]), 'data' => $series[$statusArr[0]], 'color' => '#70b41c', 'lineWidth' => 2),
            array('name' => ucfirst($statusArr[1]), 'data' => $series[$statusArr[1]], 'color' => '#f1be38', 'lineWidth' => 2),
            array('name' => ucfirst($statusArr[2]), 'data' => $series[$statusArr[2]], 'color' => '#5b8bc6', 'lineWidth' => 2),
            array('name' => ucfirst($statusArr[3]), 'data' => $series[$statusArr[3]], 'color' => '#76608a', 'lineWidth' => 2),
            array('name' => 'Total', 'data' => $incresePerDay, 'color' => '#e75435', 'lineWidth' => 2),
        ),//End series
        'title' => 'Jobs Chart',
        'subtitle' => 'For the month of '.date('F Y')
    );

?>