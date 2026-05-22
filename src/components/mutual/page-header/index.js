import React, { Component } from 'react';
import { Row, Col, Breadcrumb, Icon } from 'antd';
import './styles.less';

class PHeader extends Component {

	breadcrumbData = (data) => {
		return data.map((item, i) => {
			return (
				(item.link ?
					<Breadcrumb.Item href={item.link} key={i}>
						{item.icon && <Icon type={item.icon} />}
						<span>{item.label}</span>
					</Breadcrumb.Item>
					:
					<Breadcrumb.Item key={i}>
						{item.icon && <Icon type={item.icon} />}
						<span>{item.label}</span>
					</Breadcrumb.Item>
				)//End item.link condition
			)//End return
		});
	}//End function


	render() {
		const data = this.props;
		return (
			<div className="app-page-header wave-bg">
				<Row>
					<Col lg={12} md={24} sm={24} xs={24} className="left-991">

						<h2 className="m-0">{data.title}</h2>
						{data.desc && <p className="m-0">{data.desc}</p>}

					</Col>
					<Col lg={12} md={24} sm={24} xs={24}>

						{data.breadcrumb &&
							<div className="text-right left-991">
								<Breadcrumb>
									<Breadcrumb.Item href="#/app/dashboard">
										<Icon type="home" />
									</Breadcrumb.Item>
									{this.breadcrumbData(data.breadcrumb)}
								</Breadcrumb>
							</div>
						}

					</Col>
				</Row>
			</div>
		);
	}
}

export default PHeader;