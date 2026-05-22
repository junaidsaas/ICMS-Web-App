<?php
    include "../../../others/config.php";

    $res = array(
        'item_list' => array(),
        'city_list' => array()
    );
    $items = fetchDataFromDB("SELECT id,name FROM $items_tb WHERE status = 'active'");
    if($items['status']){$res['item_list'] = $items['data'];}

    $cities = fetchDataFromDB("SELECT id,name FROM $cities_tb");
    if($cities['status']){$res['city_list'] = $cities['data'];}

    
    $adminEmailData = fetchDataFromDB("SELECT first_name,last_name,contact_number,address FROM $users_tb WHERE role = 'admin'");
    $adminEmailData = $adminEmailData['data'][0];

    $response = array(
        'status' => true,
        'data' => $res,
        'userData' => $adminEmailData
    );

    echo json_encode($response);

?>