import React, { Component } from 'react';
import { Row, Col, Icon } from 'antd';

class Widgets extends Component {
	render() {
		const cd = this.props.count_data;
		//console.log(cd);
		return (
			<div>

				<Row gutter={20}>
					<Col lg={12} md={12} sm={12} xs={24}>
						<div className="widget-box">
							<div className="icon-container"><Icon type="solution" /></div>
							<table border="0" width="100%" className="fs-12">
								<tbody>
									<tr>
										<td width="60%" className="fs-16">{cd.complaints[4].name}:</td><td className="text-right"><span className="fs-18 float-r">{cd.complaints[4].count}</span></td>
									</tr>
									<tr>
										<td>{cd.complaints[0].name}:</td><td className="text-right"><b>{cd.complaints[0].count}</b></td>
									</tr>
									<tr>
										<td>{cd.complaints[1].name}:</td><td className="text-right"><b>{cd.complaints[1].count}</b></td>
									</tr>
									<tr>
										<td>{cd.complaints[2].name}:</td><td className="text-right"><b>{cd.complaints[2].count}</b></td>
									</tr>
									<tr>
										<td>{cd.complaints[3].name}:</td><td className="text-right"><b>{cd.complaints[3].count}</b></td>
									</tr>
								</tbody>
							</table>
						</div>
					</Col>
					<Col lg={12} md={12} sm={12} xs={24}>
						<div className="widget-box">
							<div className="icon-container"><Icon type="tool" /></div>
							<table border="0" width="100%" className="fs-12">
								<tbody>
									<tr>
										<td width="60%" className="fs-16">{cd.technicians[3].name}:</td><td className="text-right"><span className="fs-18 float-r">{cd.technicians[3].count}</span></td>
									</tr>
									<tr>
										<td>{cd.technicians[0].name}:</td><td className="text-right"><b>{cd.technicians[0].count}</b></td>
									</tr>
									<tr>
										<td>{cd.technicians[1].name}:</td><td className="text-right"><b>{cd.technicians[1].count}</b></td>
									</tr>
									<tr>
										<td>{cd.technicians[2].name}:</td><td className="text-right"><b>{cd.technicians[2].count}</b></td>
									</tr>
									<tr>
										<td>-</td><td className="text-right">-</td>
									</tr>
								</tbody>
							</table>
						</div>
					</Col>
				</Row>
				<br />
				<Row gutter={20}>
					<Col lg={12} md={12} sm={12} xs={24}>

						<div className="widget-box">
							<div className="icon-container"><Icon type="cluster" /></div>
							<table border="0" width="100%" className="fs-12">
								<tbody>
									<tr>
										<td width="60%" className="fs-16">{cd.categories[2].name}:</td><td className="text-right"><span className="fs-18 float-r">{cd.categories[2].count}</span></td>
									</tr>
									<tr>
										<td>{cd.categories[0].name}:</td><td className="text-right"><b>{cd.categories[0].count}</b></td>
									</tr>
									<tr>
										<td>{cd.categories[1].name}:</td><td className="text-right"><b>{cd.categories[1].count}</b></td>
									</tr>
									<tr>
										<td>-</td><td className="text-right"><b>-</b></td>
									</tr>
								</tbody>
							</table>
						</div>

					</Col>
					<Col lg={12} md={12} sm={12} xs={24}>

						<div className="widget-box">
							<div className="icon-container"><i className="fa fa-cubes" /></div>
							<table border="0" width="100%" className="fs-12">
								<tbody>
									<tr>
										<td width="60%" className="fs-16">{cd.items[3].name}:</td><td className="text-right"><span className="fs-18 float-r">{cd.items[3].count}</span></td>
									</tr>
									<tr>
										<td>{cd.items[0].name}:</td><td className="text-right"><b>{cd.items[0].count}</b></td>
									</tr>
									<tr>
										<td>{cd.items[1].name}:</td><td className="text-right"><b>{cd.items[1].count}</b></td>
									</tr>
									<tr>
										<td>{cd.items[2].name}:</td><td className="text-right"><b>{cd.items[2].count}</b></td>
									</tr>
								</tbody>
							</table>
						</div>

					</Col>
				</Row>

			</div>
		);//End return
	}//End render
}//End class

export default Widgets;