import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Form, Input, Row, Col, Button, Upload, Icon, message, Popconfirm } from 'antd';
import Services from '../../services';
import UploadImage from '../../externalComponents/andt-upload-and-crop-image-component'
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import ScreenLoader from '../../externalComponents/screen-loader';
import $ from 'jquery';
import './styles.less'

const FormItem = Form.Item;
const { TextArea } = Input;
const Dragger = Upload.Dragger;


class TechnicianForm extends Component {

	state = {
		loader_get: false,
		loader_post: false,
		profile_image: null,
		defaultResetImage: true,
		db_profile_img: false,
		edit_id: null,
		documents : [],
		viewDocuments : []
	}

		submitForm = (e) => {
			e.preventDefault();
			this.props.form.validateFields((err, values) => {
				if (err) { return false; }

				this.setState({ loader_post: true });
				if (this.state.edit_id) { values.id = this.state.edit_id; }
				values = Services.post_obj(values, this.state.profile_image, 'profile_image');

				let documents = this.state.documents;
				if(documents.length > 0){
					for(var i=0; i<documents.length;i++){
						values.append('documents_'+(i+1), documents[i], documents[i].name);
					}//End for loop
				}//End if condition

				Services.http('post', 'technician/post/index.php', values).then(res => {
					this.setState({ loader_post: false });
					if (res) {
						if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
						message.success("Technician has been " + (this.state.edit_id ? 'updated' : 'added') + " successfully");
						this.props.form.resetFields();
						$('.ant-upload-list-item').remove();// Removes file name (show below select file input)
						this.setState({
							defaultResetImage: false,
							profile_image: null,
							documents : []
						}, () => { this.setState({ defaultResetImage: true }) })
	
						//If it was in edit mode then redirect to item log
						if(this.state.edit_id){this.props.history.push("/app/technician-logs");}//End if condition
					}//End if condition
				});


			});//End form properties
		}//End function

		getDataById = () => {
			let id = this.props.match.params.id;
			this.setState({ loader_get: true });
			Services.http('get', 'technician/get/index.php?id=' + id).then(res => {
				this.setState({ loader_get: false });
				if (res) {
					let data = res.data;
					//console.log(data);
					this.props.form.setFieldsValue({
						name: data.name,
						contact_number: data.contact_number,
						email: data.email,
						address: data.address,
						description: data.description
					});
					//Set item image
					if (data.db_image) {
						this.setState({ db_profile_img: data.db_image }, () => {
							this.setState({ defaultResetImage: false }, () => { this.setState({ defaultResetImage: true }) })
						});
					}//End if condition

					if (data.documents) {
						let documentList = data.documents.map((item,i) => {
							return (
								<div key={i} className="m-t-5 h-27">
										<a className="tec_doc_link" rel="noopener noreferrer" target="_blank" href={item.link}>{item.docName}</a>
										<Popconfirm title="Are you sure delete this document?" onConfirm={() => this.delete_document(item.docName)} okText="Yes" cancelText="No">
											<div style={{cursor:'pointer'}} className="doc_delete_link"><i className="fa fa-times-circle"/></div>
										</Popconfirm>
								</div>
							)//End return
						});
						this.setState({ viewDocuments: documentList });
					}else{
						this.setState({ viewDocuments: [] });
					}//End if condition
					
					//Set id for edit on submit function
					this.setState({edit_id: data.id});
				}//End if condition
			});
		}//End if condition


		delete_document = (docName) => {
			let id = this.props.match.params.id;
			let postVar = {id : id, document_name : docName};
			Services.http('post', 'technician/post/delete_document.php',postVar).then(res => {
				if(res){this.getDataById();}//End res
			});
		}//End if condition





    render() {
				const { getFieldDecorator } = this.props.form;
				const multiFilesArr = this.state.documents;
				const props = {
					multiple: true,
					onRemove: (file) => {
						//Remove specific file from array by uid
						for(var i=0; i<multiFilesArr.length;i++){
							if(multiFilesArr[i].uid === file.uid){
								//console.log(file.uid);
								multiFilesArr.splice(i, 1);
								break;
							}//End if condition
						}//End for loop
						this.setState({documents : multiFilesArr  });
						//this.setState({ documents: null });
						//console.log(file);
					},
					beforeUpload: (file) => { 
						multiFilesArr.push(file);
						this.setState({documents : multiFilesArr  });
						return false;
					}
				};//End documents upload props


        return (
            <div>
								<ScreenLoader active={this.state.loader_get}>Loading application,<br />Please wait...</ScreenLoader>
                <PHeader title="Technician Form" breadcrumb={[{ label: 'Technician'}, { label: 'Add New Technician' }]}/>

								<Row gutter={20}>
									<Col lg={19} md={18} sm={24} xs={24}>

										<Form className="form-container form-style-1" onSubmit={this.submitForm}>
											<Row>
												<Col lg={8} md={8} sm={24} xs={24}>
													{this.state.defaultResetImage &&
														<UploadImage 
															title="Upload a new image"
															inputFile={true}
															onChange={(imageFile) => this.setState({profile_image : imageFile})}
															imageMaxSize={100000000}
															acceptedFileTypes = 'image/x-png, image/png, image/jpg, image/jpeg, image/gif'
															dimension={{width : 302, height : 326}}
															loadImage={{path : "",image : this.state.db_profile_img}}
														/>
													}
												</Col>
												<Col lg={16} md={16} sm={24} xs={24}>

													<Row gutter={20}>
														<Col lg={8} md={8} sm={24} xs={24}>
															<FormItem label="Technician Name" hasFeedback>{getFieldDecorator('name', {rules: [{required: true, message: 'Please input technician name'}],})(<Input placeholder="Please type name"/>)}</FormItem>
														</Col>
														<Col lg={8} md={8} sm={24} xs={24}>
															<FormItem label="Contact No" hasFeedback>{getFieldDecorator('contact_number', {rules: [{required: true, message: 'Please input contact number'}],})(<Input placeholder="Please type contact number"/>)}</FormItem>
														</Col>
														<Col lg={8} md={8} sm={24} xs={24}>
															<FormItem label="Email" hasFeedback>{getFieldDecorator('email', {rules: [{type: 'email', message: 'The input is not valid E-mail!'},{required: false, message: 'Please input email'}],})(<Input placeholder="Please type email"/>)}</FormItem>
														</Col>
													</Row>

													<Row gutter={20}>
														<Col lg={24} md={24} sm={24} xs={24}>
															<FormItem label="Address" hasFeedback>{getFieldDecorator('address', {rules: [{required: true, message: 'Please input your current address'}],})(<Input placeholder="Please type current address"/>)}</FormItem>
														</Col>
													</Row>

													<Row gutter={20}>
														<Col lg={12} md={12} sm={24} xs={24}>
															<p style={{'color': 'rgba(0, 0, 0, 0.85)'}} className="m-b-4">Upload Documents: <span className="fs-10">(Also support bulk upload)</span></p>
															<Dragger {...props}>
																<p className="ant-upload-drag-icon">
																	<Icon type="inbox" />
																</p>
																<p className="fs-14 ant-upload-text">Click or drag file to upload</p>
															</Dragger>															
															{this.state.viewDocuments.length > 0 && this.state.viewDocuments}
														</Col>
														<Col lg={12} md={12} sm={24} xs={24}>
															<style>{`.form-container textarea{height:106px !important}`}</style>
															<FormItem label="Description" hasFeedback>{getFieldDecorator('description', {rules: [{required: false, message: 'Please type some decription'}],})(
																<TextArea placeholder="Please type some description"/>
															)}</FormItem>
														</Col>
													</Row>

												</Col>
											</Row>
											<hr className="hr"/><br/>
											<div className="text-right">
												<Button className="abtn-primary" type="primary" size="large" htmlType="submit" loading={this.state.loader_post}>
													{this.state.edit_id ? 'Update Technician' : 'Add Technician'}
												</Button>
											</div>
										</Form>
										<br/>
									</Col>
									<Col lg={5} md={6} sm={24} xs={24}>
										<h3>Related links</h3>
										<p className="m-0"><a href="#/app/technician-logs">View logs</a></p>
										<p className="fs-12">You can edit, delete technician or view details</p>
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
        )//End return
		}//End render
		

		componentDidMount() {
			if(this.props.match.params.id){this.getDataById();}
		}//End componentDidUpdate

}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(TechnicianForm));