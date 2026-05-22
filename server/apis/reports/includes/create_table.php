<?php

    //print_r($arr);
		//print_r($pd);exit();

		$excelHeader = "
		<div class='text-center'>
			<h2 class='m-0'>".$reportName."</h2>
			<h3 class='m-0'>".$label."</h3>
			<p class='m-0'>".$desc."</p>
		</div>
		";

    $html = '
        <html>
					<head>
						<title>Reporting</title>
						<link href="'.$clientPath.'/css/util.css?l=er" rel="stylesheet" type="text/css"/>
						<link href="'.$clientPath.'/css/reports.css?l=er" rel="stylesheet" type="text/css"/>
						<!--[if gte mso 9]>
						<xml>
								<x:ExcelWorkbook>
										<x:ExcelWorksheets>
												<x:ExcelWorksheet>
														<x:Name>Sheet 1</x:Name>
														<x:WorksheetOptions>
																<x:Print>
																		<x:ValidPrinterInfo/>
																</x:Print>
														</x:WorksheetOptions>
												</x:ExcelWorksheet>
										</x:ExcelWorksheets>
								</x:ExcelWorkbook>
						</xml>
						<![endif]-->
					</head>
					<body>
						'.($exportType == 'excel' ?  $excelHeader : "").'
							<table class="table" width="100%" border="0">
									<tr>';
											foreach($tableCols as $key => $value){
													$html .= "<th ".($exportType == 'excel' ? "" : "width='".$value['width']."%'")." class='th'>".$value['title']."</th>";
											}//End foreach
											$html .= '
									</tr>';

									foreach($arr as $arrValue){
											$html .= '<tr>';

											$payAmountTotal = 0;
											foreach($tableCols as $key => $value){
													if($value['col'] == 'bill_amount'){$payAmountTotal = ($payAmountTotal + (int) $arrValue[$value['col']]);}//End if conditoin
													$html .= "<td class='td'>".$arrValue[$value['col']]."</td>";
											}//End foreach

											$html .= '</tr>';
									}//End foreach

									#Add row for bill amount total if it's available but not foe Excel
									if($exportType != 'excel'){
										if($payAmountTotal > 0){
											$html .= '<tr><td class="td text-right" colspan="'.(sizeof($tableCols)-1).'"><b>Total Bill Amount: </b>&nbsp;</td><td class="td">'.$payAmountTotal.'</td></tr>';
										}//End if condition
									}//End if condition



									
			$html .= '</table>
					</body>
        </html>';


		$header = "
			<table class='headerTable' style='margin-bottom:-20px' border='0' width='100%'>
				<tr>
					<td width='50%'>
						<h2>".$reportName."</h2>
						<h3>".$label."</h3>
						<p>".$desc."</p>
					</td>
					<td width='50%' style='text-align:right'>
						<img width='150px' src='".$clientPath."/image/".$mainData['clientCompanyLogo']."'/>
					</td>
				</tr>
			</table>
		";
				
		$footer = '
			<hr/>
			<table width="100%" border="0" style="font-size:12px">
					<tr>
							<td width="50%" >'.$mainData['productName'].' | '.$mainData['brandName'].'</td>
							<td width="50%" style="text-align: right;"><i>'.date("d-M-Y", strtotime($server_date)).', '.$server_time.'</i> | Page {PAGENO} of {nbpg}</td>
					</tr>
			</table>
		';


?>