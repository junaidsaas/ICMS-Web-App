import React, { Component } from 'react';
import { Row, Col, Input, Checkbox, Modal, Button, Upload, Icon, Popconfirm, message } from 'antd';
import NumberFormat from 'react-number-format';
import Services from '../../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../../store/mapStateToProps';
import mapDispatchToState from '../../../../store/action';
import $ from 'jquery';
import '../styles.less';

const { TextArea } = Input;
const Dragger = Upload.Dragger;

class StatusCompletedModal extends Component {
	state = {
		loader: false,
		bill_document: null,
		description: '',
		bill_amount: '',
		payment_desc: '',
		showBillUpload: false,
		showBillAmountInput: false,
	}

	submit = () => {
		if (this.state.bill_document && this.state.showBillAmountInput) {
			if (!this.state.bill_amount) { message.error("Please provide bill amount or uncheck the bill amount checkbox."); return false; }
		}//End if condition

		let postVar = {};
		postVar.id = this.props.data.id;
		postVar.status = this.props.data.status;
		postVar.c_number = this.props.data.complaint_number;
		postVar.item = this.props.data.item;
		postVar.requiredData = JSON.stringify({ ...this.props.store_values.brand, ...this.props.store_values.client });
		postVar.completed_status_desc = this.state.description;
		postVar.bill_amount = this.state.bill_amount;
		postVar.payment_desc = this.state.payment_desc;
		postVar = Services.post_obj(postVar, this.state.bill_document, 'bill_document');
		//console.log(postVar);
		//return false;
		this.setState({ loader: true });
		Services.http('post', 'complaint/post/status-completed-colsed.php', postVar).then(res => {
			this.setState({ loader: false });
			if (res) {
				// console.log(res);
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				message.success(`Job has been ${res.data.setStatus} successfully`);
				this.props.getData();
				this.resetAndClose();
			}//End if condition
		});
	}//End function

	resetAndClose = () => {
		this.setState({ loader: false, bill_document: null, description: '', bill_amount: '', payment_desc: '', showBillUpload: false, showBillAmountInput: false }, () => {
			$('.ant-upload-list-item').remove();// Removes file name (show below select file input)
			this.props.onClose();
		});
	}//End function

	render() {
		const data = this.props.data;
		const dataStatus = data.status === 'completed' ? 'Closed - Unbilled' : 'Completed';
		const buttonLabel = data.status === 'completed' ? 'Closed' : 'Completed';
		//console.log(data);
		const props = {
			onRemove: (file) => { this.setState({ bill_document: null }); },
			beforeUpload: (file) => { this.setState({ bill_document: file }); return false; }
		};//End documents upload props
		return (
			<div>
				<Modal
					className="complaint-modal"
					width={600}
					centered
					maskClosable={false}
					title={`Job ${buttonLabel} for (${data.complaint_number})`}
					visible={this.props.show}
					onCancel={() => this.resetAndClose()}
					footer={[
						<Popconfirm key="submit" title="Are you sure to continue?" onConfirm={this.submit} okText="Yes" cancelText="No">
							<Button type="primary" size="large" loading={this.state.loader}>{buttonLabel}</Button>
						</Popconfirm>
					]}
				>


					<p>After clicking <b>{buttonLabel}</b> button job status will be changed as <b>'{dataStatus}'</b>.</p>
					<b className="dis-block m-b-5">Description</b>
					<TextArea placeholder="Please type some description" onChange={(e) => this.setState({ description: e.target.value })} value={this.state.description} />

					<div className="m-t-10 m-b-10">
						<Checkbox checked={this.state.showBillUpload} onChange={() => this.setState({ showBillUpload: !this.state.showBillUpload }, () => {
							if (this.state.showBillUpload === false) {
								this.setState({ bill_document: null });
							}//End if condition
						})}>Do you want to upload bill document?</Checkbox>
					</div>

					{this.state.showBillUpload &&
						<span>
							<Dragger {...props} style={{ padding: '10px 0px' }} disabled={(this.state.bill_document ? true : false)}>
								<p className="ant-upload-drag-icon" style={{ marginBottom: '5px' }}>
									<Icon type="inbox" style={{ fontSize: '34px' }} />
								</p>
								<p className="ant-upload-text" style={{ fontSize: '14px' }}>Click or drag bill to upload</p>
							</Dragger>

							{/* {this.state.bill_document && 
                                    <div className="m-t-10 m-b-10">
                                        <Checkbox checked={this.state.showBillAmountInput} onChange={() => this.setState({showBillAmountInput : !this.state.showBillAmountInput}, () => {
                                            if(this.state.showBillAmountInput === false){
                                                this.setState({bill_amount : '', payment_desc : ''});
                                            }//End if condition
                                        })}>Do you have bill amount?</Checkbox>
                                    </div>
                                } */}

							{/* {(this.state.bill_document && this.state.showBillAmountInput) &&  */}
							<div className="m-t-20">
								<hr className="hr" />
								{dataStatus === 'Completed' ?
									<p className="fs-12"><b>(Optional):</b> If you provide bill amount with document, it's mean there is no need to set job status as completed, it will be changes <b>Closed - Billed</b> directly.</p>
									:
									<p className="fs-12">If you provide bill amount with document, it will be changes status as <b>Closed - Billed</b> directly.</p>
								}
								<Row gutter={20}>
									<Col lg={12} md={12} sm={24} xs={24}>
										<NumberFormat placeholder="Please type bill amount, if available" className="inputNumber" thousandSeparator={true} onValueChange={(values) => { this.setState({ bill_amount: values.value }) }} value={this.state.bill_amount} />
									</Col>
									<Col lg={12} md={12} sm={24} xs={24}>
										<Input placeholder="Please type remarks (Optional)" className="inputNumber" onChange={(e) => { this.setState({ payment_desc: e.target.value }) }} value={this.state.payment_desc} />
									</Col>
								</Row>

							</div>
							{/* } */}

						</span>
					}

				</Modal>
			</div>
		);//End return
	}//End render
}//End class

export default connect(mapStateToProps, mapDispatchToState)(StatusCompletedModal);