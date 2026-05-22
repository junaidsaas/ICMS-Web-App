import React, { Component } from 'react';
import { Button, Tabs, Spin, Menu, Dropdown, Icon, Modal, Avatar } from 'antd';
import { NavLink } from 'react-router-dom';
import DataTable from '../../externalComponents/andt-data-table-component';
import PHeader from '../../mutual/page-header';
import Services from '../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import TableColumns from './partial-logs/column-objects';
//Importing Modals
import ViewDetailsModal from './partial-logs/view-details-modal';
import AssignTechnicianModal from './partial-logs/assign-technician-modal';
import StatusCompletedModal from './partial-logs/completed-status-modal';
import UploadBillOrPaymentModal from './partial-logs/upload-bill-or-payment-modal';
import TechnicianRemarksModal from './partial-logs/tecnition-remarks-model';

const TabPane = Tabs.TabPane;
const confirm = Modal.confirm;


class ComplaintLogs extends Component {

	state = {
		loader: false,
		receivedDataLoader: false,
		showViewDetails: false,
		viewDetailsData: {},
		technicianGetLoader: false,
		showAssignTechnician: false,
		technicianData: [],
		reassignTechnician: false,
		showTaskCompletedAndClosed: false,
		showClosedWithBill: false,
		showOrEditTechnicianRemarks: false,
		showTechnicianRemarks: false
	}


	getData = (callBack) => {
		this.setState({ loader: true });
		Services.http('get', 'complaint/get/get_list.php').then(res => {
			this.setState({ loader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ data: res.data }, () => {
					callBack && callBack()
				});
			}//End if condition
		});
	}//End fcuntion


	getTechnicianData = () => {
		this.setState({ technicianGetLoader: true });
		Services.http('get', 'complaint/get/technician_data.php').then(res => {
			this.setState({ technicianGetLoader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ technicianData: res.data });
			}//End if condition
		});
	}//End function


	getReceivedDataAfterNotification = () => {
		this.setState({ receivedDataLoader: true });
		Services.http('get', 'complaint/get/getReceivedDataAfterNotification.php').then(res => {
			this.setState({ receivedDataLoader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				let data = this.state.data;
				console.log(data);
				data.received = res.data;
				this.setState({ data });
				//console.log(res.data);
			}//End if condition
		});
	}//End function



	trashConfirm = (record) => {
		let thisVar = this;
		confirm({
			title: 'Job No.' + record.complaint_number,
			content: 'Are you sure you want to throw this job in the trash?',
			okText: 'Yes',
			cancelText: 'No',
			onOk() {
				thisVar.setState({ loader: true });
				Services.http('post', 'complaint/post/trash.php', record).then(res => {
					thisVar.setState({ loader: false });
					if (res) {
						if (res.sessionError) { thisVar.props.changeStateToReducer('showLoginScreen', true); return false }
						thisVar.getData();
					}//End if condition
				});
			},
		});
	}//End trash confirm modal


	restoreConfirm = (record) => {
		let thisVar = this;
		confirm({
			title: 'Job No.' + record.complaint_number,
			content: `Do you want to restore this job with status as '${record.before_trash_status}'`,
			okText: 'Yes',
			cancelText: 'No',
			onOk() {
				thisVar.setState({ loader: true });
				Services.http('post', 'complaint/post/trash-restore.php', record).then(res => {
					thisVar.setState({ loader: false });
					if (res) {
						if (res.sessionError) { thisVar.props.changeStateToReducer('showLoginScreen', true); return false }
						thisVar.getData();
					}//End if condition
				});
			},
		});
	}//End trash confirm modal


	deleteConfirm = (record) => {
		let thisVar = this;
		confirm({
			title: 'Job No.' + record.complaint_number,
			content: 'Are you sure you want to permanently delete this job?',
			okText: 'Yes',
			okType: 'danger',
			cancelText: 'No',
			onOk() {
				thisVar.setState({ loader: true });
				Services.http('post', 'complaint/post/delete.php', record).then(res => {
					thisVar.setState({ loader: false });
					if (res) {
						if (res.sessionError) { thisVar.props.changeStateToReducer('showLoginScreen', true); return false }
						thisVar.getData();
					}//End if condition
				});
			},
		});
	}//End delete confirm modal

	render() {



		return (
			<div>
				<PHeader title="Job Logs" breadcrumb={[{ label: 'Job' }, { label: 'View Logs' }]} />
				<Spin spinning={this.state.loader || this.state.technicianGetLoader}>
					<Tabs defaultActiveKey="1" type="card" animated={false}>
						<TabPane tab={`Job Received (${(this.state.data ? this.state.data.received.length : '0')})`} key="1">
							<DataTable
								styleType={1}
								label="Status : Job Received"
								desc="All initial jobs are listed below"
								columns={TableColumns.active}
								dataSource={(this.state.data && this.state.data.received)}
								showSizeChanger={true}
								//filter="true"
								pagination={{ itemDetails: true, showOnSinglePage: true }}
								customFilter="true"
								customFilterLabel="Filter by"
								customFilterCol={[
									{ label: 'Date', value: 'insert_date' },
									{ label: 'Job No', value: 'complaint_number' },
									{ label: 'Customer Name', value: 'name' },
									{ label: 'Contact No', value: 'contact_number' },
									{ label: 'Email', value: 'email' },
									{ label: 'Item', value: 'item' },
									{ label: 'DOP', value: 'purchase_date' },
									{ label: 'Address', value: 'address' },
									{ label: 'City', value: 'city' }
								]}
							/>
						</TabPane>
						<TabPane tab={`Work In Progress (${(this.state.data ? this.state.data.work_in_progress.length : '0')})`} key="2">
							<DataTable
								styleType={1}
								label="Status : Work In Progress"
								desc="All work in grogress jobs are listed below"
								columns={TableColumns.work_in_progress}
								dataSource={(this.state.data && this.state.data.work_in_progress)}
								showSizeChanger={true}
								//filter="true"
								pagination={{ itemDetails: true, showOnSinglePage: true }}
								customFilter="true"
								customFilterLabel="Filter by"
								customFilterCol={[
									{ label: 'Date', value: 'insert_date' },
									{ label: 'Job No', value: 'complaint_number' },
									{ label: 'Customer Name', value: 'name' },
									{ label: 'Contact No', value: 'contact_number' },
									{ label: 'Email', value: 'email' },
									{ label: 'Item', value: 'item' },
									{ label: 'Technician Name', value: 'technician' },
									{ label: 'DOP', value: 'purchase_date' },
									{ label: 'Address', value: 'address' },
									{ label: 'City', value: 'city' }
								]}
							/>
						</TabPane>
						<TabPane tab={`Completed (${(this.state.data ? this.state.data.completed.length : '0')})`} key="3">
							<DataTable
								styleType={1}
								label="Status : Completed"
								desc="All complated jobs are listed below"
								columns={TableColumns.completed}
								dataSource={(this.state.data && this.state.data.completed)}
								showSizeChanger={true}
								//filter="true"
								pagination={{ itemDetails: true, showOnSinglePage: true }}
								customFilter="true"
								customFilterLabel="Filter by"
								customFilterCol={[
									{ label: 'Date', value: 'insert_date' },
									{ label: 'Job No', value: 'complaint_number' },
									{ label: 'Customer Name', value: 'name' },
									{ label: 'Contact No', value: 'contact_number' },
									{ label: 'Email', value: 'email' },
									{ label: 'Item', value: 'item' },
									{ label: 'Technician Name', value: 'technician' },
									{ label: 'Address', value: 'address' },
									{ label: 'City', value: 'city' }
								]}
							/>
						</TabPane>
						<TabPane tab={`Closed - Unbilled (${(this.state.data ? this.state.data.closed_without_bill.length : '0')})`} key="5">
							<DataTable
								styleType={1}
								label="Status : Closed - Unbilled"
								desc="All closed jobs are listed below"
								columns={TableColumns.closed_without_bill}
								dataSource={(this.state.data && this.state.data.closed_without_bill)}
								showSizeChanger={true}
								//filter="true"
								pagination={{ itemDetails: true, showOnSinglePage: true }}
								customFilter="true"
								customFilterLabel="Filter by"
								customFilterCol={[
									{ label: 'Date', value: 'insert_date' },
									{ label: 'Job No', value: 'complaint_number' },
									{ label: 'Customer Name', value: 'name' },
									{ label: 'Contact No', value: 'contact_number' },
									{ label: 'Email', value: 'email' },
									{ label: 'Item', value: 'item' },
									{ label: 'Technician Name', value: 'technician' },
									{ label: 'Address', value: 'address' },
									{ label: 'City', value: 'city' }
								]}
							/>
						</TabPane>
						<TabPane tab={`Closed - Billed (${(this.state.data ? this.state.data.closed_with_bill.length : '0')})`} key="4">
							<DataTable
								styleType={1}
								label="Status : Closed - Billed"
								desc="All closed jobs are listed below"
								columns={TableColumns.closed_with_bill}
								dataSource={(this.state.data && this.state.data.closed_with_bill)}
								showSizeChanger={true}
								//filter="true"
								pagination={{ itemDetails: true, showOnSinglePage: true }}
								customFilter="true"
								customFilterLabel="Filter by"
								customFilterCol={[
									{ label: 'Date', value: 'insert_date' },
									{ label: 'Job No', value: 'complaint_number' },
									{ label: 'Customer Name', value: 'name' },
									{ label: 'Contact No', value: 'contact_number' },
									{ label: 'Email', value: 'email' },
									{ label: 'Item', value: 'item' },
									{ label: 'Technician Name', value: 'technician' },
									{ label: 'Address', value: 'address' },
									{ label: 'City', value: 'city' }
								]}
							/>
						</TabPane>
						<TabPane tab={`Trash (${(this.state.data ? this.state.data.trash.length : '0')})`} key="6">
							<DataTable
								styleType={1}
								label="Status : Trash"
								desc="All trash jobs are listed below"
								columns={TableColumns.trash}
								dataSource={(this.state.data && this.state.data.trash)}
								showSizeChanger={true}
								//filter="true"
								pagination={{ itemDetails: true, showOnSinglePage: true }}
								customFilter="true"
								customFilterLabel="Filter by"
								customFilterCol={[
									{ label: 'Date', value: 'insert_date' },
									{ label: 'Job No', value: 'complaint_number' },
									{ label: 'Contact No', value: 'contact_number' },
									{ label: 'Customer Name', value: 'name' },
									{ label: 'Email', value: 'email' },
									{ label: 'Item', value: 'item' },
									{ label: 'DOP', value: 'purchase_date' },
									{ label: 'Address', value: 'address' },
									{ label: 'City', value: 'city' }
								]}
							/>
						</TabPane>
					</Tabs>
				</Spin>

				<ViewDetailsModal show={this.state.showViewDetails} data={this.state.viewDetailsData} onClose={() => this.setState({ showViewDetails: false })} />
				<AssignTechnicianModal
					show={this.state.showAssignTechnician}
					data={this.state.technicianData}
					complaint_data={this.state.viewDetailsData}
					onClose={() => this.setState({ showAssignTechnician: false }, () => {
						this.setState({ reassignTechnician: false })
					})}
					getData={() => this.getData()}
					reassign={this.state.reassignTechnician}
				/>
				<TechnicianRemarksModal
					show={this.state.showOrEditTechnicianRemarks}
					data={this.state.viewDetailsData}
					onClose={() => this.setState({ showOrEditTechnicianRemarks: false })}
					getData={() => this.getData()}
					showData={this.state.showTechnicianRemarks}
				/>
				<StatusCompletedModal
					show={this.state.showTaskCompletedAndClosed}
					data={this.state.viewDetailsData}
					getData={() => this.getData()}
					onClose={() => this.setState({ showTaskCompletedAndClosed: false })}
				/>
				<UploadBillOrPaymentModal
					show={this.state.showClosedWithBill}
					data={this.state.viewDetailsData}
					getData={() => this.getData()}
					onClose={() => this.setState({ showClosedWithBill: false })}
				/>
			</div>
		)//End return
	}//End render
	componentDidMount() {
		this.getData(() => {
			let getReceivedComplaint = localStorage.getItem("getReceivedComplaint");
			if ((this.state.receivedDataLoader === false) && getReceivedComplaint) {
				this.getReceivedDataAfterNotification();
				//console.log('active data');
			}//End if condition
		});
		this.getTechnicianData();


		// setInterval(() => {
		// 	let getReceivedComplaint = localStorage.getItem("getReceivedComplaint");
		// 	if ((this.state.receivedDataLoader === false) && getReceivedComplaint) {
		// 		this.getReceivedDataAfterNotification();
		// 		//console.log('active data');
		// 	}//End if condition
		// }, 1000);

		const technicianColRender = (text, row) =>
			<span className="flex-m">
				<div><Avatar shape="square" size={24} src={row.technician_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
				<div className="p-l-10">{text}</div>
				{row.technician_note && <div>&nbsp;&nbsp;<a onClick={() => this.setState({ showOrEditTechnicianRemarks: true, showTechnicianRemarks: true, viewDetailsData: row })}><i className="fa fa-commenting-o" /></a></div>}
			</span>


		TableColumns.active[8] = {
			title: 'Action',
			dataIndex: '',
			width: '4%',
			render: (record) =>
				<span>
					<Dropdown placement="bottomRight" overlay={
						<Menu style={{ width: '180px' }}>
							<Menu.Item onClick={() => this.setState({ showViewDetails: true, viewDetailsData: record })}><div><i className="fa fa-eye" /> &nbsp;&nbsp;View Details</div></Menu.Item>
							<Menu.Item><NavLink exact to={`/app/job-form/${record.id}`}><i className="fa fa-edit" /> &nbsp;&nbsp;Edit Job</NavLink></Menu.Item>
							<Menu.Item onClick={() => this.trashConfirm(record)}><div><i className="fa fa-trash-o" /> &nbsp;&nbsp;Trash</div></Menu.Item>
							<Menu.Divider />
							<Menu.Item onClick={() => this.setState({ showAssignTechnician: true, viewDetailsData: record, reassignTechnician: false })}><div><i className="fa fa-chain" /> &nbsp;&nbsp;Assign Technician</div></Menu.Item>
						</Menu>
					}
						trigger={['click']}>
						<Button size="small" className="ant-dropdown-link"><i className="fa fa-table" /> <Icon type="down" /></Button>
					</Dropdown>
				</span>
		};
		TableColumns.work_in_progress[5]['render'] = technicianColRender;
		TableColumns.work_in_progress[8] = {
			title: 'Action',
			dataIndex: '',
			width: '4%',
			render: (record) =>
				<span>
					<Dropdown placement="bottomRight" overlay={
						<Menu style={{ width: '200px' }}>
							<Menu.Item onClick={() => this.setState({ showViewDetails: true, viewDetailsData: record })}><div><i className="fa fa-eye" /> &nbsp;&nbsp;View Details</div></Menu.Item>
							<Menu.Item onClick={() => this.setState({ showAssignTechnician: true, viewDetailsData: record, reassignTechnician: true })}><div><i className="fa fa-chain" /> &nbsp;&nbsp;Re-assign Technician</div></Menu.Item>
							<Menu.Item onClick={() => this.trashConfirm(record)}><div><i className="fa fa-trash-o" /> &nbsp;&nbsp;Trash</div></Menu.Item>
							<Menu.Divider />
							<Menu.Item onClick={() => this.setState({ showOrEditTechnicianRemarks: true, showTechnicianRemarks: false, viewDetailsData: record })}><div><i className="fa fa-commenting-o " /> &nbsp;&nbsp;Technician Remarks</div></Menu.Item>
							<Menu.Item onClick={() => this.setState({ showTaskCompletedAndClosed: true, viewDetailsData: record })}><div><i className="fa fa-check" /> &nbsp;&nbsp;Complete Job</div></Menu.Item>
						</Menu>
					}
						trigger={['click']}>
						<Button size="small" className="ant-dropdown-link"><i className="fa fa-table" /> <Icon type="down" /></Button>
					</Dropdown>
				</span>
		};

		TableColumns.completed[5]['render'] = technicianColRender;
		TableColumns.completed[8] = {
			title: 'Action',
			dataIndex: '',
			width: '4%',
			render: (record) =>
				<span>
					<Dropdown placement="bottomRight" overlay={
						<Menu style={{ width: '200px' }}>
							<Menu.Item onClick={() => this.setState({ showViewDetails: true, viewDetailsData: record })}><div><i className="fa fa-eye" /> &nbsp;&nbsp;View Details</div></Menu.Item>
							<Menu.Item onClick={() => this.trashConfirm(record)}><div><i className="fa fa-trash-o" /> &nbsp;&nbsp;Trash</div></Menu.Item>
							<Menu.Divider />
							<Menu.Item onClick={() => this.setState({ showOrEditTechnicianRemarks: true, showTechnicianRemarks: false, viewDetailsData: record })}><div><i className="fa fa-commenting-o " /> &nbsp;&nbsp;Technician Remarks</div></Menu.Item>
							<Menu.Item onClick={() => this.setState({ showTaskCompletedAndClosed: true, viewDetailsData: record })}><div><i className="fa fa-check-square-o" />&nbsp;&nbsp;Close - Unbiled</div></Menu.Item>
							<Menu.Item onClick={() => this.setState({ showClosedWithBill: true, viewDetailsData: record })}><div><i className="fa fa-cloud-upload" />&nbsp;&nbsp;Close - Billed</div></Menu.Item>
						</Menu>
					}
						trigger={['click']}>
						<Button size="small" className="ant-dropdown-link"><i className="fa fa-table" /> <Icon type="down" /></Button>
					</Dropdown>
				</span>
		};

		TableColumns.closed_with_bill[5]['render'] = technicianColRender;
		TableColumns.closed_with_bill[8] = {
			title: 'Details',
			dataIndex: '',
			width: '5%',
			align:'center',
			render: (record) =>
				<span>
					<Button size="small" onClick={() => this.setState({ showViewDetails: true, viewDetailsData: record })}><i className="fa fa-eye" /></Button>
				</span>
		};

		TableColumns.closed_without_bill[5]['render'] = technicianColRender;
		TableColumns.closed_without_bill[8] = {
			title: 'Details',
			dataIndex: '',
			width: '4%',
			render: (record) =>
				<span>
					<Dropdown placement="bottomRight" overlay={
						<Menu style={{ width: '200px' }}>
							<Menu.Item onClick={() => this.setState({ showViewDetails: true, viewDetailsData: record })}><div><i className="fa fa-eye" /> &nbsp;&nbsp;View Details</div></Menu.Item>
							<Menu.Divider />
							<Menu.Item onClick={() => this.setState({ showOrEditTechnicianRemarks: true, showTechnicianRemarks: false, viewDetailsData: record })}><div><i className="fa fa-commenting-o " /> &nbsp;&nbsp;Technician Remarks</div></Menu.Item>
							<Menu.Item onClick={() => this.setState({ showClosedWithBill: true, viewDetailsData: record })}><div><i className="fa fa-cloud-upload" />&nbsp;&nbsp;Close - Billed</div></Menu.Item>
						</Menu>
					}
						trigger={['click']}>
						<Button size="small" className="ant-dropdown-link"><i className="fa fa-table" /> <Icon type="down" /></Button>
					</Dropdown>
				</span>
		};

		TableColumns.trash[8] = {
			title: 'Action',
			dataIndex: '',
			width: '4%',
			render: (record) =>
				<span>
					<Dropdown placement="bottomRight" overlay={
						<Menu >
							<Menu.Item onClick={() => this.setState({ showViewDetails: true, viewDetailsData: record })}><div><i className="fa fa-eye" /> &nbsp;&nbsp;View Details</div></Menu.Item>
							<Menu.Item onClick={() => this.restoreConfirm(record)}><div><i className="fa fa-arrow-left" /> &nbsp;&nbsp;Restore in '{record.before_trash_status}'</div></Menu.Item>
							<Menu.Item onClick={() => this.deleteConfirm(record)}><div><i className="fa fa-close" /> &nbsp;&nbsp;Delete</div></Menu.Item>
						</Menu>
					}
						trigger={['click']}>
						<Button size="small" className="ant-dropdown-link"><i className="fa fa-table" /> <Icon type="down" /></Button>
					</Dropdown>
				</span>
		};


	}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(ComplaintLogs);