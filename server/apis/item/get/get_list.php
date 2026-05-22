<?php
    
    include "../../../others/config.php";
    check_login_session();
    
    $dateFormat = array('insert_date','d-m-Y');
    $res = fetchDataFromDB("SELECT * FROM $items_tb",true,$dateFormat);

    if($res['status']){
        #Saprating array into status
        $temp = array();
        $possibleStatus = array('active','inactive','deleted');
        foreach($possibleStatus as $value){$temp[$value] = array();}//End foreach

        foreach($res['data'] as $key => $value){
            foreach($possibleStatus as $keyInner => $valueInner){
                if($value['status'] == $valueInner){

                    //Set item images
                    if(@$value['item_img']){
                        $value['db_image'] = $domainPath."/uploads/item-images/".$value['item_img'];
                    }else{
                        $value['db_image'] = '';
                    }//End if condition

                    //Set categories and sub categories values
                    $cat_id = $value['category_ref_id'];
                    $cat_res = fetchDataFromDB("SELECT name FROM $categories_tb WHERE id = '$cat_id'");
                    $value['category'] = $cat_res['data'][0]['name'];

                    $sub_cat_id = $value['sub_category_ref_id'];
                    $sub_res = fetchDataFromDB("SELECT name FROM $sub_categories_tb WHERE id = '$sub_cat_id'");
                    $value['sub_category'] = $sub_res['data'][0]['name'];


                    $temp[$valueInner][] = $value;
                }//End if condition
            }//End foreach
        }//End foreach

        #Add key into all saprated array
        foreach($possibleStatus as $key => $value){$temp[$value] = addKeyInArray($temp[$value]);}

        $res['data'] = $temp;
        
    }//End if condition

    echo json_encode($res);

?>