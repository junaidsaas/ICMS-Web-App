<?php
  ini_set('session.gc_maxlifetime', 86400);//24 Hour
  session_set_cookie_params(86400);
  session_start();
   
  function fileUpload($fileVar,$pathToUpload,$prefix = '',$maxFileSizeInKb = false){
    if(@$fileVar['name']){
    	//if no errors...
    	if(!$fileVar['error']){
    		$new_file_name = strtolower($fileVar['tmp_name']); //rename file
        //file size must be in kb
        if($maxFileSizeInKb AND $fileVar['size'] > ($maxFileSizeInKb)){
    			$valid_file = false;
          $res = array('status' => false, 'error' => 'Oops!  Your file\'s size is to large then '.$maxFileSizeInKb.'.');
    		}else{
          $valid_file = true;
        }//End if condtion
    		if($valid_file){
          $fileName = $prefix.$fileVar['name'];
          //$fileName = $fileVar['name'];
          move_uploaded_file($fileVar['tmp_name'], $pathToUpload.$fileName);
          $res = array('status' => true, 'msg' => 'Congratulations!  Your file was accepted.','fileName' => $fileName);
    		}//End if condition
    	}else{$res = array('status' => false, 'error' => 'Ooops!  Your upload triggered the following error:  '.$fileVar['error']);}//End if condition
    }else{
      $res = array('status' => false, 'error' => 'Please provide file to upload');
    }//End if condition
    return $res;
  }//End function

  #File upload and post other data (File must be uploaded then other data will be post)
  function fileUploadWithDB($fileVar,$pathToUpload,$prefix = '',$maxFileSizeInKb = false,$tableName,$colName,$whereCondition = false,$otherPostData = false,$skipArray = array(),$removeFileArr = array()){
    $res = fileUpload($fileVar,$pathToUpload,$prefix,$maxFileSizeInKb);
    $otherRes = array();
    if($res['status']){
      if($whereCondition){
        $fetchRes = fetchDataFromDB("SELECT $colName FROM $tableName WHERE $whereCondition");
        
        $oldFileName = $fetchRes['data'][0][$colName];
        $newFileName = $res['fileName'];
        if(($oldFileName &&  $oldFileName !== $newFileName)){
          @unlink($pathToUpload.$fetchRes['data'][0][$colName]);
        }//End if condition

        foreach($removeFileArr as $value){unlink($value);}//Remove files from given path (Optional)
        $updRes = runQuery("UPDATE $tableName SET $colName = '".$res['fileName']."' WHERE $whereCondition");
        if($updRes['status']){
          if($otherPostData){
            $otherRes = create_SQL_query_by_array($otherPostData,$tableName,'update',$skipArray,$whereCondition,true);
          }//End if condition
          $response = array('status' => true, 'msg' => 'File has been updated successfully', 'fileName' => $res['fileName']);
        }else{
          $response = array('status' => false, 'error' => $updRes['error']);
        }//End if condition
      }else{
        $insRes = runQuery("INSERT INTO $tableName($colName) VALUES('".$res['fileName']."')");
        if($insRes['status']){
          if($otherPostData){
            $otherRes =  create_SQL_query_by_array($otherPostData,$tableName,'update',$skipArray,"id = '".$insRes['id']."'",true);
          }//End if condition
          $response = array('status' => true, 'msg' => 'File has been updated successfully', 'fileName' => $res['fileName']);
        }else{
          $response = array('status' => false, 'error' => $insRes['error']);
        }//End if condition
      }//End where if condition
    }else{
      $response = array('status' => false, 'error' => $res['error']);
    }//End res if condition
    $response['otherColUpdateREs'] = $otherRes;
    return $response;
  }//End function

  #Post data with file or not (Data must be posted or updated and file is not required)
  #It's use for profile data where profile image could be provided or not
  function postDataWithFile(
    $postData,$tableName,$action,$skipArray,$whereCondition,$id, //Post or update data params
    $fileVar,$pathToUpload,$prefix,$colName //File upload params
  ){
    $res = create_SQL_query_by_array($postData,$tableName,$action,$skipArray,$whereCondition,true,$id);
    if($res['status']){
      $last_insert_id = $res['id'];
      if($action == 'update'){
        #if post data action is update then use same where condition
        $fileWhereCon = $whereCondition;
      }else{
        #Otherwise use last inserted id givin by 'create_SQL_query_by_array' at insert data
        $fileWhereCon = "id = '$last_insert_id'";
      }//End if condition
      $res['file_res'] = fileUploadWithDB($fileVar,$pathToUpload,$prefix,false,$tableName,$colName,$fileWhereCon);
    }//End if condition
    return $res;
  }//End function

  function getCSVdata($fileWithPath,$csv_label = true){
    $rows = array_map('str_getcsv', file($fileWithPath));
    if($csv_label){
      $header = array_shift($rows);
      $csv = array();
      foreach ($rows as $row) {$csv[] = array_combine($header, $row);}
      return $csv;
    }else{
      return $rows;
    }//End if condition
  }//End function

  function addMoreDetails($postVar){
    date_default_timezone_set("Asia/Karachi");
    $postVar['insert_date'] = date('Y-m-d');
    $postVar['insert_time'] = date('h:i:s A');
    $postVar['created_by'] = @$_SESSION['login'];
    return $postVar;
  }//End function

  function create_SQL_query_by_array($array,$tableName,$action,$skipArray,$whereCondition,$runQuery = false,$id = false){
    //Modifying skipArray for create index as value ---------------------------//
    $skipArrayMod = array();
    if(isset($skipArray)){foreach($skipArray as $value){$skipArrayMod[$value] = $value;}}
    //--------------------------------------------------------------------------//
    $colsString = "";
    $valuesString = "";
    $updateString = "";
    $valuesStringMod = "";
    //Creating Columns ---------------------------------------------------------------------------------------//
    foreach($array as $key => $value){
      if($value == 'undefined'){$value = "";}
      if($key == array_search($key,$skipArrayMod)){continue;}//if it's found any skiped value then skip this route
      if(gettype($value) == 'array'){

          //Merge All array into one array ----------------------------------//
          $newArray = array();$a = 0;
          foreach($value as $partialArray){
            foreach ($partialArray as $partialKey => $partialValue) {
              if($a == 0){ $newArray[$partialKey] = $partialValue;
              }else{ $newArray[$partialKey] = $newArray[$partialKey]."=>".$partialValue;}
            }//End inner foreach loop
            $a++;
          }//End outer foreach loop
          //print_r($newArray);
          //-------------------------------------------------------------------//
          foreach($newArray as $keyInner => $valueInner){
            if($keyInner == array_search($keyInner,$skipArrayMod)){continue;}//if it's found any skiped value then skip this route
            $colsString .= $keyInner .",";
            $valuesString .= "'".addslashes($valueInner) ."',";
            $updateString .= $keyInner." = '".addslashes($valueInner)."',";
          }//End 1st inner foreach

      }else{
        $colsString .= $key .",";
        $valuesString .= "'".addslashes($value) ."',";
        $updateString .= $key." = '".addslashes($value)."',";
      }//End dif condition
    }//End foreach
    $colsString = rtrim($colsString,",");
    $valuesString = rtrim($valuesString,",");
    $updateString = rtrim($updateString,",");

    if($action == "insert"){
      $query = "INSERT INTO $tableName(".$colsString.")VALUES(".$valuesString.")";
    }else if($action == "update"){
      $query = "UPDATE $tableName SET ".$updateString." WHERE ".$whereCondition;
    }else{
      $query = "Please provide action, e.g. 'insert' or 'update'";
    }//End if condition
    //--------------------------------------------------------------------------------------------------------//

    if($runQuery){
      return runQuery($query,$id);
    }else{
      return $query;
    }//End if condition

  }//End function

  function insert_SQL_miltiple_row($arr,$tableName,$skipArr = array(),$arrNewValuesArr = array()){
    $colNames = array();
    //print_r($skipArr);
    array_unshift($skipArr,'');
    //Getting columns
    $arr[0] = array_change_key_case($arr[0],CASE_LOWER);
    foreach($arr[0] as $key => $value){
      if(!array_search($key,$skipArr)){$colNames[] = $key;}
    }//End forech
    foreach($arrNewValuesArr as $key => $value){$colNames[] = $key;}//End forech
    $colNames = implode(",",$colNames);

    #Removing skip values from array if it's given ---#
    foreach($arr as $key => $subArr){
      foreach($skipArr as $value){unset($subArr[$value]);}
      $arr[$key] = $subArr;
    }//End foreach
    #-------------------------------------------------#

    #Add additional values in array if it's given ---#
    foreach($arr as $key => $subArr){$arr[$key] = array_merge($subArr,$arrNewValuesArr);}//End foreach
    #-------------------------------------------------#

    $valuesArr = array();
    foreach($arr as $key => $value){
      //Add quots in string for query
      foreach($value as $key => $subValue){$value[$key] = "'".str_replace("'", "",$subValue)."'";}//End foreach
      $valuesArr[] = "(".implode(",",$value).")";
    }//End foreach
    $valuesArr = implode(", ",$valuesArr);

    $sql_query = "INSERT INTO $tableName($colNames) VALUES$valuesArr";
    return runQuery($sql_query);

  }//End function

  function runQuery($query,$id = false){
      global $con;
      $res = array();
      if(!mysqli_query($con,$query)){ 
        $res['status'] = false;
        $res['response'] = 'Error';
        $res['error'] = mysqli_error($con);
      }else{
        $res['status'] = true;
        $res['response'] = 'Success';
        if($id){$res['id'] = $id;}else{$res['id'] = mysqli_insert_id($con);}
      }//End if condition
      return $res;
  }//End function

  //$dateFormat = array('insert_date,purchase_date','d-m-Y');
  function fetchDataFromDB($SQL_query,$reverce = false,$dateFormat = false,$noRecordMsg = true){
    global $con;
    $result = mysqli_query($con,$SQL_query);
    $error = mysqli_error($con);
    $arr = array();
    if(!$error){
      $i = 1;
      while($row = mysqli_fetch_assoc($result)){
        #Change date formate if available        
        if($dateFormat){
          $colNames = explode(",",$dateFormat[0]);
          foreach($colNames as $dateColVal){
            if(@$row[$dateColVal] && @$row[$dateColVal] != ""){//If this column is available them update it
              $row[$dateColVal] = date($dateFormat[1], strtotime($row[$dateColVal]));
            }//End if condition
          }//End foreach
        }//End if condition

        $row['key'] = $i;
        $arr[] = $row;
        $i++;
      }//End while loop
      if(sizeof($arr) >= 1){
        if($reverce){$arr = array_reverse($arr);}
        $res = array('status' => true, 'data' => $arr);
      }else{
        if($noRecordMsg){
          $res = array('status' => false, 'record' => true, 'error' => 'No record found');
        }else{
          $res = array('status' => true, 'data' => array());
        }//End if condition
      }//End if condition
    }else{
      $res = array('status' => false, 'error' => $error);
    }//End if condition
    return $res;
  }//End function

  function randCode($numberCount = 4){
    if($numberCount){
      $number = $numberCount;
    }else{
      $number = 4;
    }//end if condition
    return substr(md5(microtime()),rand(0,26),$number);
  }//End function

  function login_with_session($tableName,$postArr,$getColArr = '*'){
    $defaultActiveStatus = 'active';
    //Adding keys to array
    $colKey = array();
    $colValue = array();
    foreach($postArr as $key => $value){
      $colKey[] = $key;
      $colValue[] = $value;
    }//End foreach
  
    $username = "$colKey[0] = '$colValue[0]' AND ";
    $password = "$colKey[1] = '$colValue[1]'";
    $condition = $username.$password;
    if($getColArr != '*'){$getColArr = "id,status,".$getColArr;}

    $data = fetchDataFromDB("SELECT $getColArr FROM $tableName WHERE $condition");
    $response = array();
    if(isset($data['data'][0]['id'])){

      $user_id = $data['data'][0]['id'];
      $user_status = $data['data'][0]['status'];

      if($user_status != $defaultActiveStatus){
        $response['status'] = false;
        $response['error'] = 'You are '.$user_status.' by admin';
      }else{

        $_SESSION['login'] = $user_id;//save user id in session
        if(isset($_SESSION['login'])){
          $response['status'] = true;
          $response['desc'] = 'Login successful';
          $response['data'] = $data['data'][0];
        }else{
          $response['status'] = false;
          $response['error'] = 'Could not create sesion';
        }//End if condition

      }//End if condition
  
    }else{
      $response['status'] = false;
      $response['error'] = 'Invalid username or password';
    }//end if condition
    return $response;
  }//End function

  function check_login_session(){
    if(isset($_SESSION['login'])){
      return $_SESSION['login'];
    }else{
      echo json_encode(array('status' => false, 'sessionError' => true ,'error' => 'Server has been expired, please login'));
      die();
    }//End if condition
  }//End function

  function addKeyInArray($arr){
    $i = 1;
    foreach($arr as $key => $value){
      $value['key'] = $i++;
      $arr[$key] = $value;
    }
    return $arr;
  }//End function

  function callAPI($method = 'GET', $url, $data = false){
    //if($data){$data = json_encode($data);}
    $curl = curl_init();
    switch ($method){
      case "POST":
          curl_setopt($curl, CURLOPT_POST, 1);
          if($data){curl_setopt($curl, CURLOPT_POSTFIELDS, $data);}
          break;
      case "PUT":
          curl_setopt($curl, CURLOPT_CUSTOMREQUEST, "PUT");
          if($data){curl_setopt($curl, CURLOPT_POSTFIELDS, $data);}
          break;
      default:
          if($data){$url = sprintf("%s?%s", $url, http_build_query($data));}
    }//End switch
    // OPTIONS:
    curl_setopt($curl, CURLOPT_URL, $url);
    curl_setopt($curl, CURLOPT_HTTPHEADER, array("cache-control: no-cache"));
    curl_setopt($curl, CURLOPT_RETURNTRANSFER, 1);
    curl_setopt($curl, CURLOPT_HTTPAUTH, CURLAUTH_BASIC);
    // EXECUTE:
    $result = curl_exec($curl);
    if(!$result){die("Connection Failure");}
    curl_close($curl);
    return $result;
  }//End function

  function getHtmlFromURL($url,$statusCode = false){
    $c = curl_init($url);
    curl_setopt($c, CURLOPT_RETURNTRANSFER, true);
    //curl_setopt(... other options you want...)
    $html = curl_exec($c);
    if (curl_error($c)){die(curl_error($c));}
    // Get the status code
    $status = curl_getinfo($c, CURLINFO_HTTP_CODE);
    curl_close($c);
    
    if($statusCode){
      return array('html' => $html, 'status' => $status);
    }else{
      return $html;
    }//End if condition
  }//End runction

  function createHtmlFileFromUrl($url,$path,$fileName,$fileType = 'html'){
    $html = getHtmlFromURL($url);
    if($html){
      $res = createFile($html,$path,$fileName,$fileType);
      $res['html'] = $html;
      return $res;
    }else{
      return array('status' => false, 'error' => 'This url dose not allow to use HTML');
    }//End if condition
  }//End function

  function createFile($content,$path,$fileName,$fileType){
    if($fileName){
      if($fp = fopen($path.$fileName.".".$fileType,"wb")){
        fwrite($fp,$content);
        fclose($fp);
        $res = array('status' => true, 'fileName' => $fileName.".".$fileType);
      }else{
        $res = array('status' => false, 'error' => 'File could not created');
      }//End if condition
    }else{
      $res = array('status' => false, 'error' => 'Please provide file name');
    }//End if condition
    return $res;
  }//End function

  function array_unique_multidymential($arr){
    return array_map("unserialize", array_unique(array_map("serialize", $arr)));
  }//End function

  function duplicateDBRow($tableName,$id,$skipCols,$updateCols = null){
    $res =  fetchDataFromDB("SELECT * FROM $tableName WHERE id = '$id'");
    $keys = null;
    foreach($res['data'][0] as $key => $value){
      if($key == array_search($key,$skipCols)){continue;}//if it's found any skiped value then skip this route
      $keys .= '`'.$key.'`,';
    }//End foreach
    $keys = substr($keys,0,strlen($keys)-1);
    //return $keys;

    $res = runQuery("INSERT INTO $tableName ($keys) SELECT $keys FROM $tableName WHERE id = '$id'");
    if($updateCols){
      if($res['status']){
        $updateCol = "";
        foreach($updateCols as $key => $value){$updateCol .= "`".$key."` = '".$value."', ";}//End foreach
        $updateCol = substr($updateCol,0,strlen($updateCol)-2);
        $id = $res['id'];
        $res = runQuery("UPDATE $tableName SET $updateCol WHERE id = '$id'",$id);
      }//End if condition
    }//End if condition
    return $res;
  }//End function

  function encrypt_decrypt($action, $string,$ENCRYPTION_KEY,$secret_iv = 'secret_key'){
      $output = false;
      $encrypt_method = "AES-256-CBC";
      $secret_key = $ENCRYPTION_KEY;
      //$secret_iv = 'This is my secret iv';
      // hash
      $key = hash('sha256', $secret_key);

      // iv - encrypt method AES-256-CBC expects 16 bytes - else you will get a warning
      $iv = substr(hash('sha256', $secret_iv), 0, 16);
      if ( $action == 'encrypt' ) {
          $output = openssl_encrypt($string, $encrypt_method, $key, 0, $iv);
          $output = base64_encode($output);
      }else if( $action == 'decrypt' ){
          $output = openssl_decrypt(base64_decode($string), $encrypt_method, $key, 0, $iv);
      }
      return $output;
  }//End function

  function findInMultidimensionalArray($key,$value,$arr,$strict = false){
    foreach ($arr as $item) {
      if(($strict ? $item[$key] === $value : $item[$key] == $value)){
        return true;
      }//end if condition
    }//End foreach
    return false;
  }//end function

  function sortDate($arr){
    usort($arr, function ($a, $b) {return strtotime($a) - strtotime($b);});
    return $arr;
  }//end fucntion

  function dateByDays($startDate,$days = false,$format,$endData = false){
    if(!$days){
      $date1 = date_create($startDate);
      $date2 = date_create($endData);
      $daysCount = date_diff($date1,$date2);
      $days = $daysCount->format("%a");
    }//End if condition

    $resData = array();
    $resData[] = date($format,strtotime($startDate));
    $curData = $startDate;
    for($i=0;$i<$days;$i++){
      $date = strtotime("+1 day", strtotime($curData));
      $curData = date($format, $date);
      $resData[] = $curData;
    }//End for loop

    return $resData;
  }//End Function

  function ip_info($ip = NULL, $purpose = "location") {
    $errorMsg = "Please provide valid IP address or set keyword as 'visitor' for visitor IP";
    if(!isset($ip)){return $errorMsg;}
    if($ip == 'visitor'){$ip = getUserRealIP();}//End if condition
    if(!filter_var($ip, FILTER_VALIDATE_IP)){return $errorMsg;}//End if condition

    $output     = NULL;
    $purpose    = str_replace(array("name", "\n", "\t", " ", "-", "_"), NULL, strtolower(trim($purpose)));
    $support    = array("country", "countrycode", "state", "region", "city", "location", "address");
    $continents = array(
        "AF" => "Africa",
        "AN" => "Antarctica",
        "AS" => "Asia",
        "EU" => "Europe",
        "OC" => "Australia (Oceania)",
        "NA" => "North America",
        "SA" => "South America"
    );
    if(filter_var($ip, FILTER_VALIDATE_IP) && in_array($purpose, $support)){
        //$ipdat = @json_decode(file_get_contents("http://www.geoplugin.net/json.gp?ip=" . $ip));
        $ipdat = json_decode(callAPI("GET","http://www.geoplugin.net/json.gp?ip=" . $ip),true);
        //echo "<pre>";print_r($ipdat);echo "</pre>";
        //return false;
        if (strlen(trim($ipdat['geoplugin_countryCode'])) == 2) {
            switch ($purpose) {
                case "location":
                    $output = array(
                        "city"           => @$ipdat['geoplugin_city'],
                        "state"          => @$ipdat['geoplugin_regionName'],
                        "country"        => @$ipdat['geoplugin_countryName'],
                        "country_code"   => @$ipdat['geoplugin_countryCode'],
                        "continent"      => @$continents[strtoupper($ipdat['geoplugin_continentCode'])],
                        "latitude"       => @$ipdat['geoplugin_latitude'],
                        "longitude"      => @$ipdat['geoplugin_longitude'],
                        "continent_code" => @$ipdat['geoplugin_continentCode'],
                        "ip_address"     => $ip
                    );
                    break;
                case "address":
                    $address = array($ipdat['geoplugin_countryName']);
                    if (strlen($ipdat['geoplugin_regionName']) >= 1)
                        $address[] = $ipdat['geoplugin_regionName'];
                    if (strlen($ipdat['geoplugin_city']) >= 1)
                        $address[] = $ipdat['geoplugin_city'];
                    $output = implode(", ", array_reverse($address));
                    break;
                case "city":
                    $output = $ipdat['geoplugin_city'];
                    break;
                case "state":
                    $output = $ipdat['geoplugin_regionName'];
                    break;
                case "region":
                    $output = $ipdat['geoplugin_regionName'];
                    break;
                case "country":
                    $output = $ipdat['geoplugin_countryName'];
                    break;
                case "countrycode":
                    $output = $ipdat['geoplugin_countryCode'];
                    break;
            }
        }
    }
    return $output;
}

  function getUserRealIP(){
      // Get real visitor IP behind CloudFlare network
      if(isset($_SERVER["HTTP_CF_CONNECTING_IP"])){
        $_SERVER['REMOTE_ADDR'] = $_SERVER["HTTP_CF_CONNECTING_IP"];
        $_SERVER['HTTP_CLIENT_IP'] = $_SERVER["HTTP_CF_CONNECTING_IP"];
      }//End if condition
      $client  = @$_SERVER['HTTP_CLIENT_IP'];
      $forward = @$_SERVER['HTTP_X_FORWARDED_FOR'];
      $remote  = $_SERVER['REMOTE_ADDR'];

      if(filter_var($client, FILTER_VALIDATE_IP)){
          $ip = $client;
      }elseif(filter_var($forward, FILTER_VALIDATE_IP)){
          $ip = $forward;
      }else{
          $ip = $remote;
      }//End if condition
      return $ip;
  }//End function


  #Date Increment and Decrement
  function dateIncDecDays($date,$day = 1,$format = "Y-m-d"){
    $date = strtotime("+".$day." day", strtotime($date));
    return date($format, $date);
  }//End function

  #Date compare
  function dateCpr($comparableDate,$compateSign,$compareWithDate){
    $comparableDate  = strtotime(date("Y-m-d", strtotime($comparableDate)));
    $compareWithDate = strtotime(date("Y-m-d", strtotime($compareWithDate)));
    switch($compateSign) {
        case '==': return $comparableDate == $compareWithDate;break;
        case '>': return $comparableDate > $compareWithDate;break;
        case '<': return $comparableDate < $compareWithDate;break;
        case '>=': return $comparableDate >= $compareWithDate;break;
        case '<=': return $comparableDate <= $compareWithDate;break;
    }//End switch case
  }//End function

  #Date compare between
  function dateCprBet($comparableDate,$compareWithDateArr,$notEqual = false){
    $comparableDate  = strtotime(date("Y-m-d", strtotime($comparableDate)));
    $compareWithDateArr[0] = strtotime(date("Y-m-d", strtotime($compareWithDateArr[0])));
    $compareWithDateArr[1] = strtotime(date("Y-m-d", strtotime($compareWithDateArr[1])));
    if($notEqual){
        return ($comparableDate > $compareWithDateArr[0] && $comparableDate < $compareWithDateArr[1]);
    }else{
        return ($comparableDate >= $compareWithDateArr[0] && $comparableDate <= $compareWithDateArr[1]);
    }//End if condition

  }//End function

  #Date difference
  function dateDifference($dateTime){
    $today          = new DateTime('now');
    $givenDateTime  = new DateTime($dateTime);
    $difference = $today->diff($givenDateTime);

    $res = "";

    $year = $difference->format('%y');
    $month = $difference->format('%m');
    $days = $difference->format('%d');
    $hour = $difference->format('%h');
    $mint = $difference->format('%i');

    if($year){
      if($year > 1){
        $res .= $year." years ";
      }else{
        $res .= $year." year ";
      }//End if condition
    }else{
      if($month){
        if($month > 1){
          $res .= $month." months ";
        }else{
          $res .= $month." month ";
        }//End if condition
      }else{
        if($days){
          if($days > 1){
            $res .= $days." days ";
          }else{
            $res .= $days." day ";
          }//End if condition
        }else{
          if($hour){
            if($hour > 1){
              $res .= $hour." hours ";
            }else{
              $res .= $hour." hour ";
            }//End if condition
          }else{
              if($mint){
                  $res .= $mint." minutes ";
              }//End if condition
          }//End if condition
        }//End if condition
      }//End if condition
    }//Emnd if condition
    return $res;
  }//End if condition

  #Redirect
  function redirect($url, $statusCode = 303){
    header('Location: ' . $url, true, $statusCode);
    die();
  }//End if condition

  #Saprate data by status
  function saprate_array_by_status($statusArr,$data){
    $res = array();
    foreach($statusArr as $value){$res[$value] = array();}//End foreach
    foreach($data as $key => $value){
        foreach($statusArr as $keyInner => $valueInner){
            if($value['status'] == $valueInner){$res[$valueInner][] = $value;}//End if condition
        }//End foreach
    }//End foreach
    return $res;
  }//End function

  #Save file with given content
  function saveFile($filename,$filecontent,$folderPath){
    if(strlen($filename)>0){
      if(!file_exists($folderPath)) {mkdir($folderPath);}
        $file = @fopen($folderPath . DIRECTORY_SEPARATOR . $filename,"w");
        if($file != false){
          fwrite($file,$filecontent);
          fclose($file);
          return 1;
        }
        return -2;
    }
    return -1;
}//End function

#Email (PHP Mailer)
function emailPHPMailer($senderArr,$receiverArr,$content,$SMTPArray = false,$attachment = false){
  $res = array();
  if(!@$receiverArr[0]['email']){
    $res['status'] = false;
    $res['error'] = "Email is not available";
  }//End if condition
  
  $mail = new PHPMailer(true);
  $mail->CharSet = 'UTF-8';

  if($SMTPArray){
    $mail->IsSMTP();                                      // set mailer to use SMTP
    $mail->Host = $SMTPArray['host'];  // specify main and backup server
    $mail->SMTPAuth = true;     // turn on SMTP authentication
    $mail->Username = $SMTPArray['username'];  // SMTP username
    $mail->Password = $SMTPArray['password']; // SMTP password
    //If SMTP requires TLS encryption then set it
    if(@$SMTPArray['SMTPSecure']){
      $mail->SMTPSecure = "tls";
    }//End if condition
    //Set TCP port to connect to 
    if($SMTPArray['port']){
      $mail->Port = 587;
    }//End if condition
  }//End if condition

  $mail->From = $senderArr['email'];
  $mail->FromName = $senderArr['name'];

  foreach($receiverArr as $value){
    if($value['name']){
      $mail->addAddress($value['email'], $value['name']);
    }else{
      $mail->addAddress($value['email']);
    }//End if condition
  }//End foreach

  //Provide file path and name of the attachments
  if($attachment){
    foreach($attachment as $value){
      if($value['name']){
        $mail->addAttachment($value['path'], $value['name']);
      }else{
        $mail->addAttachment($value['path']);
      }//End if condition
    }//End foreach
  }//End foreach

  $mail->isHTML(true);
  $mail->Subject = $content['subject'];
  $mail->Body = $content['body'];
  $mail->AltBody = $content['plaintext'];
  //$mail->SMTPDebug = 4;

  try{
    $mail->send();
    $res['status'] = true;
    $res['msg'] = "Message has been sent successfully";
  }catch(Exception $e){
    $res['status'] = false;
    $res['error'] = $mail->ErrorInfo;
  }
  return $res;
}//End function


#Spedific template function form Innotech Cloud application
function emailTemplate($content){
  global $clientPath;
  global $mainData;
  return $template = '
  <html>
      <div style="border:1px solid #dedede;padding:30px;background:#f5f5f5;border-radius: 10px;">
          <div style="background:#fff;padding:20px;border-radius: 10px;border: 1px solid #e2e2e2;">
              <table border="0" width="100%">
                  <tr>
                      <td width="50%">'.$content['header'].'</td>
                      <td width="50%" align="right"><img width="150px" src="'.$clientPath.'/image/'.$mainData['clientCompanyLogo'].'"/></td>
                  </tr>
              </table>
              <hr style="border: 0.5pt solid #ebebec"/>
              <div style="padding:10px 0px;">
                  '.$content['body'].'
              </div>
          </div>
          <div style="border:0px solid red;text-align:center;color:#888888;padding-top:30px">
              '.$content['footer'].'
          </div>
      </div>        
  </html>
  ';
}//End function



?>
