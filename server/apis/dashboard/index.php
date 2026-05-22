<?php

    include "../../others/config.php";
    check_login_session();

    #Set status array
    $complaintsStatusArr = array('received','work in progress','completed','closed');

    include "./includes/chart.php";//print_r($resChart);exit();
    include "./includes/counts.php";//print_r($resCount);exit();

    

    $res = array(
        'status' => true,
        'count_data' => array(),
        'chart_data' => $resChart,
        'count_data' => $resCount
        
    );
    echo json_encode($res);

    
?>