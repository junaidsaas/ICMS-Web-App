import React, { Component } from 'react';
import { Menu, Dropdown, Badge, Icon } from 'antd';
import { withRouter } from "react-router";
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import Firestore from '../../firestore';

class Notifications extends Component {

	state = {
		notificationList: []
	}//End state

	getNotificationData = () => {
		const db = Firestore.firestore();
		db.collection('technorama').where("id", ">", 0).orderBy("id", "desc").onSnapshot(res => {
			var tempArr = [];
			res.forEach(doc => {tempArr.push(doc.data());});
			this.setState({notificationList : tempArr});
			localStorage.setItem("getReceivedComplaint", true);
			setTimeout(() => {
				localStorage.removeItem("getReceivedComplaint");
			},500);
			
		},(error) => {console.log('Notification error!', error);});
	}//End function

	viewAndDeleteNotification = (data) => {
		const db = Firestore.firestore();
		db.collection("technorama").doc((data.id).toString()).delete().then().catch(error => {console.error("Error deleting notification: ", error);});
		window.open(window.domainPath+'/customer_forms/'+data.c_number+'.pdf', 'Notification', 'width=820,height=650');
	}//End function

	render() {
		const dfv = this.props.store_values.client;
		const notification = (
			<Menu className="header-drop-down-notification" >
				{
					this.state.notificationList.length > 0 ?
					this.state.notificationList.map((item, i) => {
						return (
							<Menu.Item key={i} onClick={ () => this.viewAndDeleteNotification(item) }>
								<div className="item-block text-center p-r-15">
									<Icon type="down-circle" className="fs-45" />
								</div>
								<div>
									<div className="fs-15 lh-1-5 fw-bold">{item.name}</div>
									<div className="fs-12 lh-1-5"><b>C No:</b> {item.c_number}</div>
									<div className="fs-12 lh-1-5"><b>Item:</b> {item.item}</div>
									<div className="fs-10 lh-1-5">{item.date}</div>
								</div>
							</Menu.Item>
						)
					})
					: 
					<div className="no-notification-found">
						No data found
					</div>
				}
			</Menu>
		);

		return (
			<div>
				<Dropdown overlay={notification} placement="bottomRight" trigger={['click']}>
					<a href="#/">
						<Badge count={this.state.notificationList.length} style={{
							backgroundColor: dfv.accentColor2,
							color: dfv.accentFontColor2,
							boxShadow: `0 0 0 1px ${dfv.accentColor2} inset`,
							top: '-3px', right: '-2px'
						}}>
							<Icon type="notification" />
						</Badge>
					</a>
				</Dropdown>
			</div>
		);//End return
	}//End render
	componentDidMount(){
		this.getNotificationData();
	}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(withRouter(Notifications));