<?php

	//Local Host
	$con = mysqli_connect("localhost","root","","ycms") or die("Connection was not established");
	$domainPath = "http://localhost/myProjects/react/YushinCMS/YushinCMS/server";
	$clientPath = "http://localhost/myProjects/react/YushinCMS/YushinCMS/public";

	//Technorama Host
	//$con = mysqli_connect("localhost","techeuip_ycms_user","NT.[7d#+JwEg","techeuip_ycms") or die("Connection was not established");
	//$domainPath = "https://icms.innotechcloud.com/server";
	//$clientPath = "https://icms.innotechcloud.com";

	//Innotech Cloud Host
	// $con = mysqli_connect("localhost","u272433291_ycms_user","jWNRb&yAQs0{","u272433291_ycms") or die("Connection was not established");
	// $domainPath = "https://icms.innotechcloud.com/server";
	// $clientPath = "https://icms.innotechcloud.com";

	
	//Tables name
	$users_tb = "users";
	$complaint_tb = "complaint";
	$technician_tb = "technician";
	$categories_tb = "categories";
	$sub_categories_tb = "sub_categories";
	$items_tb = "items";
	$cities_tb = "cities";

	define("ENCRYPTION_KEY", "&@#Fs7$!A*ER$");
	

	#Access Cross Ogirin --------------------------------------------------------//
	// array holding allowed Origin domains
	$allowedOrigins = array(
	//'(http(s)://)?(www\.)?my\-domain\.com',
	'http://localhost:3000',
	'http://localhost:3001',
	'http://icms.innotechcloud.com',
	'https://icms.innotechcloud.com',
	'http://complaint.innotechcloud.com',
	'https://complaint.innotechcloud.com'
	);

	if (isset($_SERVER['HTTP_ORIGIN']) && $_SERVER['HTTP_ORIGIN'] != '') {
		foreach ($allowedOrigins as $allowedOrigin) {
			if (preg_match('#' . $allowedOrigin . '#', $_SERVER['HTTP_ORIGIN'])) {
				header('Access-Control-Allow-Origin: ' . $_SERVER['HTTP_ORIGIN']);
				header('Access-Control-Allow-Methods: GET, PUT, POST, DELETE, OPTIONS');
				header('Access-Control-Max-Age: 1000');
				header('Access-Control-Allow-Headers: Content-Type, Authorization, X-Requested-With');
				header('Access-Control-Allow-Credentials: true');//For browser cookies setup by php session
				break;
			}//End if condition
		}//End foreach
	}//End if condition
	//----------------------------------------------------------------------//

	#Set Post Array
	if(isset($_SERVER["CONTENT_TYPE"]) && strpos($_SERVER["CONTENT_TYPE"], "application/json") !== false) {$_POST = array_merge($_POST, (array) json_decode(trim(file_get_contents('php://input')), true));}

	#Server dae time
	date_default_timezone_set("Asia/Karachi");
	$server_date = date('Y-m-d');
	$server_time = date('h:i:s A');

	#Email sender
	// $emailSenderArr = array('email' => 'complaint@innotechcloud.online','name' => 'Syed Zohair Atif');
	// $SMTPCred = array(
	// 	'host' => 'mail.innotechcloud.online',
	// 	'username' => 'techeuip',
	// 	'password' => 'NiJnx77PaZAa',
	// 	'port' => '2083'
	// );

	#Email sender
	$emailSenderArr = array('email' => 'inquiry@innotechcloud.com','name' => 'Kashif Fazal');
	$SMTPCred = array(
		'host' => 'smtp.hostinger.com',
		'username' => 'inquiry@innotechcloud.com',
		'password' => 'Xqzh8)G_vq,A',
		'port' => '465',
		'SMTPSecure' => 'ssl'
	);

?>