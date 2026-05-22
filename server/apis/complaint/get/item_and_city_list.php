<?php
    include "../../../others/config.php";
    check_login_session();

    $res = array(
        'item_list' => array(),
        'city_list' => array()
    );
    $items = fetchDataFromDB("SELECT id,name FROM $items_tb WHERE status = 'active'");
    if($items['status']){$res['item_list'] = $items['data'];}

    $cities = fetchDataFromDB("SELECT id,name FROM $cities_tb");
    if($cities['status']){$res['city_list'] = $cities['data'];}

    $response = array(
        'status' => true,
        'data' => $res
    );

    echo json_encode($response);

?>