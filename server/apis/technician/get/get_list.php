<?php

    include "../../../others/config.php";
    check_login_session();

    $dateFormat = array('insert_date','d-m-Y');
    $res = fetchDataFromDB("SELECT * FROM $technician_tb",true,$dateFormat);

    if($res['status']){
        #Saprating array into status
        $temp = array();
        $possibleStatus = array('active','inactive','trash');
        foreach($possibleStatus as $value){$temp[$value] = array();}//End foreach

        foreach($res['data'] as $key => $value){
            foreach($possibleStatus as $keyInner => $valueInner){
                if($value['status'] == $valueInner){

                    if(@$value['profile_image']){
                        $value['db_image'] = $domainPath."/uploads/technician-profile-images/".$value['profile_image'];
                    }//End if condition


                    //Getting documents with path-------------------//
                    if($value['documents']){
                        $documents = explode("=>",$value['documents']);
                        $real_documents = array();
                        foreach($documents as $value_doc){
                            if($value_doc){
                                $real_documents[] = array(
                                    'docName' => $value_doc,
                                    'link' => $domainPath."/uploads/technician-documents/".$value_doc
                                );
                            }//End if concition
                        }//End foreach
                        $value['documents'] = $real_documents;
                    }//End if condition
                    //-----------------------------------------------//

                    if(!@$value['email']){
                        $value['email'] = '-';
                    }//End if condition

                    $temp[$valueInner][] = $value;
                }//End if condition
            }//End foreach
        }//End foreach
            
        #Add key into all saprated array
        foreach($possibleStatus as $key => $value){$temp[$value] = addKeyInArray($temp[$value]);}

        $res['data'] = $temp;

    }
    echo json_encode($res);



?>
