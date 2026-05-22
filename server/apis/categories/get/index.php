<?php

    include "../../../others/config.php";
    check_login_session();
    $dateFormat = array('insert_date','d-m-Y');
    $res = fetchDataFromDB("SELECT * FROM $categories_tb",true,$dateFormat,false);

    echo json_encode($res);

?>