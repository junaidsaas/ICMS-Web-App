import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Form, Input, Select, Row, Col, Button, message, Spin } from 'antd';
import Services from '../../services';
import UploadImage from '../../externalComponents/andt-upload-and-crop-image-component'
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';

const FormItem = Form.Item;
const Option = Select.Option;

class UserProfile extends Component {

	constructor(props) {
		super(props);
		this.lsnu = this.props.store_values.localStorageNameUser;
		this.state = {
			ud: Services.getUserData(this.lsnu),
			loader: false,
			profile_image: null,
			db_profile_img: null,
		}//End state
	}


	submitForm = (e) => {
		e.preventDefault();
		this.props.form.validateFields((err, values) => {
			if (err) { return false; }
			this.setState({ loader: true });
			values.id = this.state.ud.id;
			values = Services.post_obj(values, this.state.profile_image, 'profile_image');
			Services.http('post', 'user-profile/post/index.php', values).then(res => {
				this.setState({ loader: false });
				if (res) {
					if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
					message.success("Profile has been updated successfully");
					Services.setUserData(this.lsnu,res.data);
					this.props.changeStateToReducer('profile_data',res.data);//Update local storage data
				}//End if condition
			});
		});//End form properties
	}//End function

	getData = () => {
		this.setState({ loader: true });
		let user_id = this.state.ud.id;
		Services.http('get', 'user-profile/get/index.php?id=' + user_id).then(res => {
			this.setState({ loader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				let data = res.data;
				this.props.form.setFieldsValue({
					first_name: data.first_name,
					last_name: data.last_name,
					gender: data.gender,
					contact_number: data.contact_number,
					email: data.email,
					address: data.address
				});
				//Set item image
				if (data.db_image) { this.setState({ db_profile_img: data.db_image }); }//End if condition
			}//End if condition
		});
	}//End function


	render() {
		const { getFieldDecorator } = this.props.form;
		return (
			<div>
				<PHeader title="User Profile" breadcrumb={[{ label: 'User Profile' }]} />

				<Row gutter={20}>
					<Col lg={19} md={19} sm={24} xs={24}>
						<Spin spinning={this.state.loader} tip="Loading data">
							<Form className="form-container form-style-1" onSubmit={this.submitForm}>
								<Row>
									<Col lg={7} md={7} sm={24} xs={24}>
										<UploadImage
											title="Upload a new image"
											inputFile={true}
											onChange={(imageFile) => this.setState({ profile_image: imageFile })}
											imageMaxSize={100000000}
											acceptedFileTypes='image/x-png, image/png, image/jpg, image/jpeg, image/gif'
											dimension={{ width: 254, height: 280 }}
											loadImage={{ path: "", image: this.state.db_profile_img }}
										/>
									</Col>
									<Col lg={17} md={17} sm={24} xs={24}>

										<Row gutter={20}>
											<Col lg={12} md={12} sm={24} xs={24}>
												<FormItem label="First Name" hasFeedback>{getFieldDecorator('first_name', { rules: [{ required: true, message: 'Please input first name' }], })(<Input placeholder="Please type first name" />)}</FormItem>
											</Col>
											<Col lg={12} md={12} sm={24} xs={24}>
												<FormItem label="Last Name" hasFeedback>{getFieldDecorator('last_name', { rules: [{ required: true, message: 'Please input last number' }], })(<Input placeholder="Please type last number" />)}</FormItem>
											</Col>
										</Row>

										<Row gutter={20}>
											<Col lg={12} md={12} sm={24} xs={24}>
												<FormItem label="Gender" hasFeedback>{getFieldDecorator('gender', { initialValue: "", rules: [{ required: true, message: 'Please select gender' }] })(
													<Select>
														<Option value="">-Select-</Option>
														<Option value="Male">Male</Option>
														<Option value="Female">Female</Option>
													</Select>
												)}</FormItem>
											</Col>
											<Col lg={12} md={12} sm={24} xs={24}>
												<FormItem label="Contact No" hasFeedback>{getFieldDecorator('contact_number', { rules: [{ required: true, message: 'Please input contact number' }], })(<Input placeholder="Please type contact number" />)}</FormItem>
											</Col>
										</Row>

										<Row gutter={20}>
											<Col lg={12} md={12} sm={24} xs={24}>
												<FormItem label="Email" hasFeedback>{getFieldDecorator('email', { rules: [{ type: 'email', message: 'The input is not valid E-mail!' }, { required: true, message: 'Please input email' }], })(<Input placeholder="Please type your email" />)}</FormItem>
											</Col>
											<Col lg={12} md={12} sm={24} xs={24}>
												<FormItem label="Company / Shop Address" hasFeedback>{getFieldDecorator('address', { rules: [{ required: true, message: 'Please input your current address' }], })(<Input placeholder="Please type current address" />)}</FormItem>
											</Col>
										</Row>

									</Col>
								</Row>
								<hr className="hr" /><br />
								<div className="text-right">
									<Button className="abtn-primary" type="primary" size="large" htmlType="submit" loading={this.state.loader}>Update Profile</Button>
								</div>
							</Form>
						</Spin>
					</Col>
					<Col lg={5} md={5} sm={24} xs={24}>
						<h3>Related links</h3>
						<p className="m-0"><a href="#/app/reset-password">Reset Password</a></p>
						<p className="fs-12">You can reset your password</p>
						<p className="m-0"><a href="#/app/job-form">Add job</a></p>
						<p className="fs-12">You can add new job</p>
						<p className="m-0"><a href="#/app/categories">Create new catagories</a></p>
						<p className="fs-12">Any item is needed to be add in catagory</p>
						<p className="m-0"><a href="#/app/item-form">Items</a></p>
						<p className="fs-12">Item can be edit or delete</p>
						<p className="m-0"><a href="#/app/reports">Reporting</a></p>
						<p className="fs-12">View all kind of reports e.g. status, date, item and technician wise and more...</p>
					</Col>
				</Row>
			</div>
		);//End return
	}//End render

	componentDidMount() {
		this.getData();
	}//End componentDidUpdate
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(UserProfile));