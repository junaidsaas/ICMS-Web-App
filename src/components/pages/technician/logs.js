import React, { Component } from 'react';
import { Row, Col, Button, Tabs, Spin, Avatar, Menu, Dropdown, Icon } from 'antd';
import { NavLink } from 'react-router-dom';
import PHeader from '../../mutual/page-header';
import DataTable from '../../externalComponents/andt-data-table-component';
import Services from '../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import ViewDetailsModal from './partial-logs/view-details-modal';

const TabPane = Tabs.TabPane;

class TechnicianLogs extends Component {

	state = {
		loader: false,
		viewDetails: false,
		viewDetailsData: {}
	}

	getData = () => {
		this.setState({ loader: true });
		Services.http('get', 'technician/get/get_list.php').then(res => {
			this.setState({ loader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ data: res.data });
				//console.log(this.state.data);
			}//End if condition
		});
	}//End function

	bulkActionHandler = (rows, status) => {
		let postVar = {
			'status': status,
			'technician_ids': rows.selectedRowIds,
		}
		console.log(postVar);
		this.setState({ loader: true });
		Services.http('post', 'technician/post/bulk_action.php', postVar).then(res => {
			this.setState({ loader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				//console.log(res);
				this.getData();
			}//End if condition
		});
	}//End function


	render() {
		const columns = [
			{
				title: 'Sr',
				dataIndex: 'key',
				width: '5%',
				sorter: (a, b) => a.key - b.key,
			}, {
				title: 'Technician Name',
				dataIndex: 'name',
				width: '30%',
				sorter: (a, b) => a.name.length - b.name.length,
				render: (text, row) =>
					<span className="flex-m">
						<div><Avatar shape="square" size={24} src={row.db_image} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
						<div className="p-l-10">{text}</div>
					</span>
			}, {
				title: 'Contact Number',
				dataIndex: 'contact_number',
				width: '18%',
				sorter: (a, b) => a.contact_number.length - b.contact_number.length,
			}, {
				title: 'Email',
				dataIndex: 'email',
				width: '22%',
				sorter: (a, b) => a.email.length - b.email.length,
			}, {
				title: 'Insert Date',
				dataIndex: 'insert_date',
				width: '19%',
				sorter: (a, b) => a.email.length - b.email.length,
				render: (text, row) =>
					<span>{row.insert_date}, {row.insert_time}</span>
			}, {
				title: 'Action',
				dataIndex: '',
				width: '6%',
				render: (record) =>
					<span>
						<Dropdown placement="bottomRight" overlay={
							<Menu style={{ width: '160px' }}>
								<Menu.Item onClick={() => this.setState({ viewDetails: true, viewDetailsData: record })}>
									<div><i className="fa fa-eye" /> &nbsp;&nbsp;View Details</div>
								</Menu.Item>
								<Menu.Item>
									<NavLink exact to={`/app/technician-form/${record.id}`}>
										<i className="fa fa-edit" /> &nbsp;&nbsp;Edit Technician
									</NavLink>
								</Menu.Item>
							</Menu>
						}
							trigger={['click']}>
							<Button size="small" className="ant-dropdown-link">
								<i className="fa fa-table" /> <Icon type="down" />
							</Button>
						</Dropdown>
					</span>
			}];
		return (
			<div>
				<PHeader title="Technician Logs" breadcrumb={[{ label: 'Technician' }, { label: 'View List' }]} />

				<Row gutter={20}>
					<Col lg={19} md={18} sm={24} xs={24}>

						<Spin spinning={this.state.loader}>
							<Tabs defaultActiveKey="1" type="card" animated={false}>
								<TabPane tab={`Active (${(this.state.data ? this.state.data.active.length : '0')})`} key="1">
									<DataTable
										styleType={1}
										label="Status : Active Technicians"
										desc="All active technicians are listed below"
										columns={columns}
										dataSource={(this.state.data && this.state.data.active)}
										showSizeChanger={true}
										//filter="true"
										pagination={{ itemDetails: true, showOnSinglePage: true }}
										bulkAction={[
											{ 'label': 'In Active', 'value': 'inactive' },
											{ 'label': 'Trash', 'value': 'trash' }
										]}
										bulkActionHandler={(rows, status) => this.bulkActionHandler(rows, status)}
										rowSelection={true}
										customFilter="true"
										customFilterLabel="Filter by"
										customFilterCol={[
											{ label: 'Technicion Name', value: 'name' },
											{ label: 'Contact Number', value: 'contact_number' },
											{ label: 'Address', value: 'address' },
											{ label: 'Email', value: 'email' },
											{ label: 'Inserted Date', value: 'insert_date' }
										]}
									/>
								</TabPane>
								<TabPane tab={`In Active (${(this.state.data ? this.state.data.inactive.length : '0')})`} key="2">
									<DataTable
										styleType={1}
										label="Status : In Active Technicians"
										desc="All in active technicians are listed below"
										columns={columns}
										dataSource={(this.state.data && this.state.data.inactive)}
										showSizeChanger={true}
										//filter="true"
										pagination={{ itemDetails: true, showOnSinglePage: true }}
										bulkAction={[
											{ 'label': 'Active', 'value': 'active' },
											{ 'label': 'Trash', 'value': 'trash' }
										]}
										bulkActionHandler={(rows, status) => this.bulkActionHandler(rows, status)}
										rowSelection={true}
										customFilter="true"
										customFilterLabel="Filter by"
										customFilterCol={[
											{ label: 'Technicion Name', value: 'name' },
											{ label: 'Contact Number', value: 'contact_number' },
											{ label: 'Address', value: 'address' },
											{ label: 'Email', value: 'email' },
											{ label: 'Inserted Date', value: 'insert_date' }
										]}
									/>
								</TabPane>
								<TabPane tab={`Trash (${(this.state.data ? this.state.data.trash.length : '0')})`} key="3">
									<DataTable
										styleType={1}
										label="Status : Trash"
										desc="All technicians in trash are listed below"
										columns={columns}
										dataSource={(this.state.data && this.state.data.trash)}
										showSizeChanger={true}
										//filter="true"
										pagination={{ itemDetails: true, showOnSinglePage: true }}
										bulkAction={[
											{ 'label': 'Active', 'value': 'active' },
											{ 'label': 'In Active', 'value': 'inactive' },
										]}
										bulkActionHandler={(rows, status) => this.bulkActionHandler(rows, status)}
										rowSelection={true}
										customFilter="true"
										customFilterLabel="Filter by"
										customFilterCol={[
											{ label: 'Technicion Name', value: 'name' },
											{ label: 'Contact Number', value: 'contact_number' },
											{ label: 'Address', value: 'address' },
											{ label: 'Email', value: 'email' },
											{ label: 'Inserted Date', value: 'insert_date' }
										]}
									/>
								</TabPane>
							</Tabs>
						</Spin>

					</Col>
					<Col lg={5} md={6} sm={24} xs={24}>
						<Button className="abtn-primary w-full m-b-15" onClick={() => this.props.history.push('/app/technician-form')} type="primary" size="large">Add New Technician</Button>


						<h3>Related links</h3>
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

				<ViewDetailsModal show={this.state.viewDetails} data={this.state.viewDetailsData} onClose={() => this.setState({ viewDetails: false })} />
			</div>
		)//End return
	}//End render
	componentDidMount() { this.getData(); }//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(TechnicianLogs);
