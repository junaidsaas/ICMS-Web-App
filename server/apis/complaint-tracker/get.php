<?php
    
    include "../../others/config.php";
    $res = fetchDataFromDB("SELECT first_name,last_name,contact_number,address FROM $users_tb WHERE role = 'admin'");
    echo json_encode($res);

?>