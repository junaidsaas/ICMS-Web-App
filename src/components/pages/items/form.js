import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Form, Input, Select, Row, Col, Button, message } from 'antd';
import Services from '../../services';
import UploadImage from '../../externalComponents/andt-upload-and-crop-image-component'
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import ScreenLoader from '../../externalComponents/screen-loader';

const FormItem = Form.Item;
const Option = Select.Option;
const { TextArea } = Input;

class ItemForm extends Component {

	state = {
		loader_get: false,
		loader_post: false,
		data: null,
		hold_catagory_id: null,
		item_image: null,
		defaultResetImage: true,
		db_item_img: false,
		edit_id: null
	}
	submitForm = (e) => {
		e.preventDefault();
		this.props.form.validateFields((err, values) => {
			if (err) { return false; }
			this.setState({ loader_post: true });
			if (this.state.edit_id) { values.id = this.state.edit_id; }
			values = Services.post_obj(values, this.state.item_image, 'item_img');
			Services.http('post', 'item/post/index.php', values).then(res => {
				this.setState({ loader_post: false });
				if (res) {
					if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
					message.success("Item has been " + (this.state.edit_id ? 'updated' : 'added') + " successfully");
					this.props.form.resetFields();
					this.setState({
						defaultResetImage: false,
						item_image: null,
						hold_catagory_id: null,
					}, () => { this.setState({ defaultResetImage: true }) })

					//If it was in edit mode then redirect to item log
					if(this.state.edit_id){this.props.history.push("/app/item-logs");}//End if condition
				}//End if condition
			});
		});//End form properties
	}//End function

	getCategoriesData = () => {
		this.setState({ loader_get: true });
		Services.http('get', 'sub-categories/get/index.php').then(res => {
			this.setState({ loader_get: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ data: res.data }, () => {
					//If edit is available in params then call function
					if(this.props.match.params.id){this.getDataById();};
				});
			}//End if condition
		});
	}//End function

	category_list = (data) => {
		return data.map((item) => { return (<Option key={item.id} value={item.id}>{item.name}</Option>) });
	}//End function

	sub_category_list = (id) => {
		let mainData = this.state.data;
		var sub_data = {}
		for (var i = 0; i < mainData.length; i++) {
			if (id.trim() === mainData[i]['id'].trim()) {
				sub_data = mainData[i]['sub_cat'];
				break;
			}//End if condition
		}//End for loop
		return sub_data.map((item) => { return (<Option key={item.id} value={item.id}>{item.name}</Option>) });
	}//End function


	getDataById = () => {
		let id = this.props.match.params.id;
		this.setState({ loader_get: true });
		Services.http('get', 'item/get/index.php?id=' + id).then(res => {
			this.setState({ loader_get: false });
			if (res) {
				let data = res.data;
				//console.log(data);
				this.props.form.setFieldsValue({
					name: data.name,
					category_ref_id: data.category_ref_id,
					sub_category_ref_id: data.sub_category_ref_id,
					description: data.description
				});
				//Set item image
				if (data.db_image) {
					this.setState({ db_item_img: data.db_image }, () => {
						this.setState({ defaultResetImage: false }, () => { this.setState({ defaultResetImage: true }) })
					});
				}//End if condition

				this.setState({
					//For calling sub categories list
					hold_catagory_id: data.category_ref_id,
					//Set id for edit on submit function
					edit_id: data.id
				});
			}//End if condition
		});
	}//End if condition



	render() {
		const { getFieldDecorator } = this.props.form;
		const st = this.state;
		return (
			<div>
				<ScreenLoader active={st.loader_get}>Loading application,<br />Please wait...</ScreenLoader>
				<PHeader title="Item Form" breadcrumb={[{ label: 'Items' }, { label: 'Add New Item' }]} />

				<Row gutter={20}>
					<Col lg={19} md={18} sm={24} xs={24}>

						<Form className="form-container form-style-1" onSubmit={this.submitForm}>
							<Row gutter={10}>
								<Col lg={6} md={8} sm={24} xs={24}>
									{st.defaultResetImage &&
										<UploadImage
											title="Upload a new image"
											inputFile={true}
											onChange={(imageFile) => this.setState({ item_image: imageFile })}
											imageMaxSize={100000000}
											acceptedFileTypes='image/x-png, image/png, image/jpg, image/jpeg, image/gif'
											dimension={{ width: 222, height: 230 }}
											label="Upload Item Image"
											loadImage={{
												path: '',
												image: (this.state.db_item_img ? this.state.db_item_img : `${process.env.PUBLIC_URL}/image/item-upload-img.jpg`)
											}}
										/>
									}
								</Col>
								<Col lg={18} md={16} sm={24} xs={24}>

									<Row gutter={20}>
										<Col lg={8} md={8} sm={24} xs={24}>
											<FormItem label="Item Name" hasFeedback>{getFieldDecorator('name', { rules: [{ required: true, message: 'Please input item name' }], })(<Input placeholder="Please type item name" />)}</FormItem>
										</Col>
										<Col lg={8} md={8} sm={24} xs={24}>
											<FormItem value="" label="Category" hasFeedback>{getFieldDecorator('category_ref_id', { initialValue: "", rules: [{ required: true, message: 'Please select category' }] })(
												<Select 
												showSearch
												optionFilterProp="children"
												filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
												onChange={
													(e) => {
														this.setState({ hold_catagory_id: e })
														this.props.form.setFieldsValue({ sub_category_ref_id: '' });
													}
												}>
													<Option value="">-Select-</Option>
													{st.data && this.category_list(st.data)}
												</Select>
											)}</FormItem>
										</Col>
										<Col lg={8} md={8} sm={24} xs={24}>
											<FormItem label="Sub category" hasFeedback>{getFieldDecorator('sub_category_ref_id', { initialValue: "", rules: [{ required: true, message: 'Please select sub category' }] })(
												<Select
													showSearch
													optionFilterProp="children"
													filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
												>
													<Option value="">-Select-</Option>
													{st.hold_catagory_id && this.sub_category_list(st.hold_catagory_id)}
												</Select>
											)}</FormItem>
										</Col>
									</Row>

									<Row gutter={20}>
										<Col lg={24} md={24} sm={24} xs={24}>
											<style>{`.form-container textarea{height:106px !important}`}</style>
											<FormItem label="Description" hasFeedback>{getFieldDecorator('description', { initialValue: "", rules: [{ required: false, message: 'Please type some decription' }], })(
												<TextArea placeholder="Please type some description" />
											)}</FormItem>
										</Col>
									</Row>

								</Col>
							</Row>
							<hr className="hr" /><br />
							<div className="text-right">
								<Button className="abtn-primary" type="primary" size="large" htmlType="submit" loading={this.state.loader_post}>
									{this.state.edit_id ? 'Update Item' : 'Add Item'}
								</Button>
							</div>
						</Form>
						<br />

					</Col>
					<Col lg={5} md={6} sm={24} xs={24}>
						<h3>Related links</h3>
						<p className="m-0"><a href="#/app/item-logs">View logs</a></p>
						<p className="fs-12">You can edit or view item history</p>
						<p className="m-0"><a href="#/app/job-form">Add job</a></p>
						<p className="fs-12">You can add new job</p>
						<p className="m-0"><a href="#/app/technician-form">Add technician</a></p>
						<p className="fs-12">You can add new technician from here</p>
						<p className="m-0"><a href="#/app/categories">Create new catagories</a></p>
						<p className="fs-12">Any item is needed to be add in catagory</p>
						<p className="m-0"><a href="#/app/reports">Reporting</a></p>
						<p className="fs-12">View all kind of reports e.g. status, date, item and technician wise and more...</p>
					</Col>
				</Row>


			</div>
		)//End return
	}//End render
	componentDidMount() {
		this.getCategoriesData();
	}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(ItemForm));

