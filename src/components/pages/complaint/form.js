import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Form, Input, DatePicker, Select, Row, Col, Button, message } from 'antd';
import Services from '../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import ScreenLoader from '../../externalComponents/screen-loader';
import moment from 'moment';



const FormItem = Form.Item;
const Option = Select.Option;
const { TextArea } = Input;

class ComplaintForm extends Component {
	
	state = {
		loader_get: false,
		loader_post: false,
		list_data: null,
		edit_id: null
	}

	submitForm = (e) => {
		e.preventDefault();
		this.props.form.validateFields((err, values) => {
			if (err) { return false; }
			this.setState({ loader_post: true });
			if (this.state.edit_id) { values.id = this.state.edit_id; }
			Services.http('post', 'complaint/post/index.php',values).then(res => {
				this.setState({ loader_post: false });
				if (res) {
					if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
					message.success("Job has been " + (this.state.edit_id ? 'updated' : 'added') + " successfully");
					this.props.form.resetFields();

					if(this.state.edit_id){this.props.history.push("/app/job-logs");}//End if condition
				}//End if condition
			});

		});//End form properties
	}//End function

	getListData = () => {
		this.setState({ loader_get: true });
		Services.http('get', 'complaint/get/item_and_city_list.php',true).then(res => {
			this.setState({ loader_get: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ list_data: res.data });
				//console.log(this.state.list_data);
				if(this.props.match.params.id){this.getDataById();};
			}//End if condition
		});
	}//End function

	getDataById = () => {
		let id = this.props.match.params.id;
		this.setState({ loader_get: true });
		Services.http('get', 'complaint/get/index.php?id=' + id).then(res => {
			this.setState({ loader_get: false });
			if (res) {
				let data = res.data;
				//console.log(data);
				this.props.form.setFieldsValue({
					name: data.name,
					contact_number: data.contact_number,
					email: data.email,
					address: data.address,
					city_ref_id: data.city_ref_id,
					item_ref_id: data.item_ref_id,
					description: data.description
				});

				if(data.purchase_date){
					this.props.form.setFieldsValue({purchase_date: moment(data.purchase_date)});
				}//End if condition


				//Set id for edit on submit function
				this.setState({edit_id: data.id});
			}//End if condition
		});
	}//End if condition



	render() {
		const { getFieldDecorator } = this.props.form;
		return (
			<div>
				<ScreenLoader active={this.state.loader_get}>Loading application,<br />Please wait...</ScreenLoader>
				<PHeader title="Job Form" breadcrumb={[{ label: 'Job' }, { label: 'Add New Job' }]} />


				<Row gutter={20}>
					<Col lg={19} md={18} sm={24} xs={24}>

						<Form className="form-container form-style-1" onSubmit={this.submitForm}>
							
							<Row gutter={20}>
								<Col lg={8} md={8} sm={24} xs={24}>
									<FormItem label="Customer Name" hasFeedback>{getFieldDecorator('name', {rules: [{required: true, message: 'Please input your name'}],})(<Input placeholder="Please type your name"/>)}</FormItem>
								</Col>
								<Col lg={8} md={8} sm={24} xs={24}>
									<FormItem label="Contact No" hasFeedback>{getFieldDecorator('contact_number', {rules: [{required: true, message: 'Please input contact number'}],})(<Input placeholder="Please type contact number"/>)}</FormItem>
								</Col>
								<Col lg={8} md={8} sm={24} xs={24}>
									<FormItem label="Email" hasFeedback>{getFieldDecorator('email', {rules: [{type: 'email', message: 'The input is not valid E-mail!'},{required: false, message: 'Please input email'}],})(<Input placeholder="Please type your email"/>)}</FormItem>
								</Col>
							</Row>
							
							<Row gutter={20}>
								<Col lg={24} md={24} sm={24} xs={24}>
									<FormItem label="Address" hasFeedback>{getFieldDecorator('address', {rules: [{required: true, message: 'Please input your current address'}],})(<Input placeholder="Please type current address"/>)}</FormItem>
								</Col>
							</Row>

							<Row gutter={20}>
								<Col lg={8} md={8} sm={24} xs={24}>
									<FormItem label="City" hasFeedback>{getFieldDecorator('city_ref_id',{initialValue: "", rules: [{required: true, message: 'Please select your city'}]})(
										<Select
											showSearch
											optionFilterProp="children"
											filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
										>
											<Option value="">-Select-</Option>
											{this.state.list_data && 
												this.state.list_data.city_list.map((item,i) => {
													return(<Option key={i} value={item.id}>{item.name}</Option>)
												})
											}
										</Select>
									)}</FormItem>
								</Col>
								<Col lg={8} md={8} sm={24} xs={24}>
									<FormItem label="Date of Purchase" hasFeedback>{getFieldDecorator('purchase_date', {rules: [{required: false, message: 'Please select date'}],})(<DatePicker format={'DD-MM-YYYY'}/>)}</FormItem>
								</Col>
								<Col lg={8} md={8} sm={24} xs={24}>
									<FormItem label="Item" hasFeedback>{getFieldDecorator('item_ref_id',{initialValue: "", rules: [{required: true, message: 'Please select your item'}]})(
										<Select
											showSearch
											optionFilterProp="children"
											filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
										>
											<Option value="">-Select-</Option>
											{this.state.list_data && 
												this.state.list_data.item_list.map((item,i) => {
													return(<Option key={i} value={item.id}>{item.name}</Option>)
												})
											}
											<Option value="other">Other</Option>
										</Select>
									)}</FormItem>
                				</Col>
							</Row>

							<Row gutter={20}>
								<Col lg={24} md={24} sm={24} xs={24}>
									<FormItem label="Write Your Message" hasFeedback>{getFieldDecorator('description', {rules: [{required: false, message: 'Please type some decription'}],})(<TextArea rows={4} placeholder="Please type some description"/>)}</FormItem>
								</Col>
							</Row>

							<hr className="hr"/><br/>

							<div className="text-right">
								<Button type="primary" size="large" htmlType="submit" loading={this.state.loader_post}>
									{this.state.edit_id ? 'Update Job' : 'Add Job'}
								</Button>
							</div>

						</Form>
						<br/>
					</Col>
					<Col lg={5} md={6} sm={24} xs={24}>
						<h3>Related links</h3>
						<p className="m-0"><a href="#/app/job-logs">View logs</a></p>
						<p className="fs-12">You can edit, delete jobs or view history</p>
						<p className="m-0"><a href="#/app/technician-form">Add technician</a></p>
						<p className="fs-12">You can add new technician from here</p>
						<p className="m-0"><a href="#/app/categories">Create new catagories</a></p>
						<p className="fs-12">Any item is needed to be add in catagory</p>
						<p className="m-0"><a href="#/app/item-form">Items</a></p>
						<p className="fs-12">Item can be edit or delete</p>
						<p className="m-0"><a href="#/app/reports">Reporting</a></p>
						<p className="fs-12">View all kind of reports e.g. status, date, item and technician wise and more...</p>
					</Col>
				</Row>


			</div>
		)//End return
	}//End render
	componentDidMount() {
		this.getListData();
	}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(ComplaintForm));