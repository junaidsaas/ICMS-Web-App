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

class ItemLogs extends Component {

	state = {
		loader : false,
		viewDetails : false,
		viewDetailsData : {}
	}

	getData = () => {
		this.setState({ loader: true });
		Services.http('get', 'item/get/get_list.php').then(res => {
			this.setState({ loader: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ data: res.data });
			}//End if condition
		});
	}//End fcuntion


	bulkActionHandler = (rows, status) => {
		let postVar = {
			'status': status,
			'item_ids': rows.selectedRowIds,
		}
		console.log(postVar);
		this.setState({ loader: true });
		Services.http('post', 'item/post/bulk_action.php',postVar).then(res => {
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
				title: 'Item Name',
				dataIndex: 'name',
				width: '35%',
				sorter: (a, b) => a.name.length - b.name.length,
				render: (text, row) =>
					<span className="flex-m">
						<div><Avatar shape="square" size={24} src={row.db_image} style={{ backgroundColor: '#5db8fd', fontSize:'12px' }}><i className="fa fa-exclamation-triangle"/></Avatar></div>
						<div className="p-l-10">{text}</div>
					</span>
			}, {
				title: 'Category',
				dataIndex: 'category',
				width: '18%',
				sorter: (a, b) => a.category.length - b.category.length,
			}, {
				title: 'Sub Category',
				dataIndex: 'sub_category',
				width: '18%',
				sorter: (a, b) => a.sub_category.length - b.sub_category.length,
			}, {
				title: 'Insert Date',
				dataIndex: 'insert_date',
				width: '18%',
				sorter: (a, b) => a.insert_date - b.insert_date,
				render: (text, row) => 
					<span>{row.insert_date}, {row.insert_time}</span>
				
			}, {
				title: 'Action',
				dataIndex: '',
				width: '6%',
				render: (record) =>
					<span>
						<Dropdown placement="bottomRight" overlay={
							<Menu style={{width:'150px'}}>
								<Menu.Item onClick={() => this.setState({viewDetails : true, viewDetailsData : record})}>
									<div><i className="fa fa-eye"/> &nbsp;&nbsp;View Details</div>
								</Menu.Item>
								<Menu.Item>
									<NavLink exact to={`/app/item-form/${record.id}`}>
										<i className="fa fa-edit"/> &nbsp;&nbsp;Edit Item
									</NavLink>
								</Menu.Item>
							</Menu>
							}
							trigger={['click']}>
								<Button size="small" className="ant-dropdown-link">
									<i className="fa fa-table"/> <Icon type="down" />
								</Button>
						</Dropdown>
					</span>

			}];



		return (
			<div>
				<PHeader title="Item Logs" breadcrumb={[{ label: 'Items' }, { label: 'View List' }]} />

				<Row gutter={20}>
					<Col lg={19} md={18} sm={24} xs={24}>

						<Spin spinning={this.state.loader}>
							<Tabs defaultActiveKey="1" type="card" animated={false}>
								<TabPane tab={`Active (${(this.state.data ? this.state.data.active.length : '0')})`} key="1">
									<DataTable
										styleType={1}
										label="Status : Active Items"
										desc="All active items are listed below"
										columns={columns}
										dataSource={(this.state.data && this.state.data.active)}
										showSizeChanger={true}
										//filter="true"
										pagination={{ itemDetails: true, showOnSinglePage: true }}
										bulkAction={[
											{ 'label': 'In Active', 'value': 'inactive' },
											{ 'label': 'Deleted', 'value': 'deleted' }
										]}
										bulkActionHandler={(rows, status) => this.bulkActionHandler(rows, status)}
										rowSelection={true}
										customFilter="true"
										customFilterLabel="Filter by"
										customFilterCol={[
											{ label: 'Item Name', value: 'name' },
											{ label: 'Category', value: 'category' },
											{ label: 'Sub Category', value: 'sub_category' },
											{ label: 'Inserted Date', value: 'insert_date' }
										]}
									/>
								</TabPane>
								<TabPane tab={`In Active (${(this.state.data ? this.state.data.inactive.length : '0')})`} key="2">
									<DataTable
										styleType={1}
										label="Status : In Active Items"
										desc="All in active items are listed below"
										columns={columns}
										dataSource={(this.state.data && this.state.data.inactive)}
										showSizeChanger={true}
										//filter="true"
										pagination={{ itemDetails: true, showOnSinglePage: true }}
										bulkAction={[
											{ 'label': 'Active', 'value': 'active' },
											{ 'label': 'Deleted', 'value': 'deleted' }
										]}
										bulkActionHandler={(rows, status) => this.bulkActionHandler(rows, status)}
										rowSelection={true}
										customFilter="true"
										customFilterLabel="Filter by"
										customFilterCol={[
											{ label: 'Item Name', value: 'name' },
											{ label: 'Category', value: 'category' },
											{ label: 'Sub Category', value: 'sub_category' },
											{ label: 'Inserted Date', value: 'insert_date' }
										]}
									/>
								</TabPane>
								<TabPane tab={`Deleted (${(this.state.data ? this.state.data.deleted.length : '0')})`} key="3">
									<DataTable
										styleType={1}
										label="Status : Deleted Items"
										desc="All deleted Items are listed below"
										columns={columns}
										dataSource={(this.state.data && this.state.data.deleted)}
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
											{ label: 'Item Name', value: 'name' },
											{ label: 'Category', value: 'category' },
											{ label: 'Sub Category', value: 'sub_category' },
											{ label: 'Inserted Date', value: 'insert_date' }
										]}
									/>
								</TabPane>
							</Tabs>
						</Spin>

					</Col>
					<Col lg={5} md={6} sm={24} xs={24}>
						<Button className="abtn-primary w-full m-b-15" onClick={() => this.props.history.push('/app/item-form')} type="primary" size="large">Add New Item</Button>


						<h3>Related links</h3>
						<p className="m-0"><a href="#/app/job-form">Add job</a></p>
						<p className="fs-12">You can add new job</p>
						<p className="m-0"><a href="#/app/categories">Create new catagories</a></p>
						<p className="fs-12">Any item is needed to be add in catagory</p>
						<p className="m-0"><a href="#/app/item-form">Items</a></p>
						<p className="fs-12">Item can be edit or delete</p>
						<p className="m-0"><a href="#/app/item-form">Reporting</a></p>
						<p className="fs-12">View all kind of reports e.g. status, date, item and technician wise and more...</p>
					</Col>
				</Row>


				<ViewDetailsModal show={this.state.viewDetails} data={this.state.viewDetailsData} onClose={() => this.setState({viewDetails : false})}/>

			</div>
		)//End return
	}//End render
	componentDidMount() {this.getData();}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(ItemLogs);