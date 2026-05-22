<?php
    include "../../../others/config.php";
    check_login_session();
    
    $id = $_POST['id'];
    $res = postDataWithFile(
        $_POST,$users_tb,'update',array(),"id = '$id'",$id,
        @$_FILES['profile_image'],"../../../uploads/user-profile-images/",randCode(5)."_","profile_image"
    );//End calling function

    if($res['status']){
        $data = fetchDataFromDB("SELECT id,first_name,last_name,profile_image FROM $users_tb WHERE id = '$id'");
        $data = $data['data'][0];
        $res['data'] = array(
            'id' => $data['id'],
            'first_name' => $data['first_name'],
            'last_name' => $data['last_name'],
            'profile_image' => $data['profile_image'],
            'status' => 'active'
        );
    }

    echo json_encode($res);

?>

