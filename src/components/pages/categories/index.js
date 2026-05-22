import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Row, Col, Form } from 'antd';
import Category from './partial/1-add-category';
import SubCategory from './partial/2-add-sub-category';

import './styles.less';




class Categories extends Component {

	state = {cat_data : null}//End state

	render() {
		return (
			<div>
				<PHeader title="Categories" breadcrumb={[{ label: 'Categories' }]} />

				<Row gutter={20}>
					<Col lg={19} md={24} sm={24} xs={24}>

						<Row gutter={20}>
							<Col lg={15} md={15} sm={24} xs={24}>
								<Category pass_category={(data) => this.setState({cat_data : data})}/>
							</Col>
							<Col lg={9} md={9} sm={24} xs={24} className="bg-side-line">
								<SubCategory cat_data={this.state.cat_data}/>
							</Col>
						</Row>

						<br />
					</Col>
					<Col lg={5} md={24} sm={24} xs={24} className="bg-side-line">
						<h3>Related links</h3>
						<p className="m-0"><a href="#/app/job-form">Add job</a></p>
						<p className="fs-12">You can add new job</p>
						<p className="m-0"><a href="#/app/technician-form">Add technician</a></p>
						<p className="fs-12">You can add new technician from here</p>
						<p className="m-0"><a href="#/app/item-form">Items</a></p>
						<p className="fs-12">Item can be edit or delete</p>
						<p className="m-0"><a href="#/app/reports">Reporting</a></p>
						<p className="fs-12">View all kind of reports e.g. status, date, item and technician wise and more...</p>
					</Col>
        </Row>


      </div>
		)//End return
	}//End render
}//End class

export default Form.create()(Categories);
