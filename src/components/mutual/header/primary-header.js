import React, { Component } from 'react';
import { NavLink } from 'react-router-dom';
import { withRouter } from "react-router";
import { Row, Col, Menu, Dropdown, Avatar, Icon } from 'antd';

import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import Services from '../../services';
import Notifications from './notification-primary-header';
import './primary-header-styles.less';

class PrimaryHeader extends Component {

  constructor(props){
    super(props);
    this.lsnu = this.props.store_values.localStorageNameUser;
    this.state  = { ud : Services.getUserData(this.lsnu) }//End state
    this.domainPath = window.domainPath;
  }//End constructor

  signOut = () => {
    this.props.history.push(process.env.PUBLIC_URL+'/login');
    localStorage.removeItem(this.lsnu);
    setTimeout(()=>{this.props.changeStateToReducer('profile_data',null);},1000);
  }//End function


  render() {

    const menu = (
      <Menu className="header-drop-down">
        <Menu.Item key="0">
          <NavLink exact to="/app/user-profile"><Icon type="user" /> &nbsp;User Profile</NavLink>
        </Menu.Item>
        <Menu.Item key="1">
          <NavLink exact to="/app/reset-password"><Icon type="lock" /> &nbsp;Reset Password</NavLink>
        </Menu.Item>
        <Menu.Divider />
        <Menu.Item key="3" onClick={this.signOut}>
          <Icon type="logout" /> Sign out
        </Menu.Item>
      </Menu>
    );


    const dfv = this.props.store_values.client;

    const ud = this.state.ud; 
    const pd = this.props.store_values.profile_data;
    //Getting Profile image
    const profile_image = this.domainPath+'/uploads/user-profile-images/'+
    ((pd && pd.profile_image) ? pd.profile_image :(ud.profile_image ? ud.profile_image : ''));
    return (
      <div>

        {/** Default background from theme*/}
        <style>{`.primaryHeader{
            background: ${dfv.headerGredColor1};
            background: -moz-radial-gradient(circle, ${dfv.headerGredColor1} 46%, ${dfv.headerGredColor2} 100%);
            background: -webkit-radial-gradient(circle, ${dfv.headerGredColor1} 46%, ${dfv.headerGredColor2} 100%);
            background: radial-gradient(circle, ${dfv.headerGredColor1} 46%, ${dfv.headerGredColor2} 100%);
            filter: progid:DXImageTransform.Microsoft.gradient(startColorstr="${dfv.headerGredColor1}",endColorstr="${dfv.headerGredColor2}",GradientType=1);
          }`}
        </style>
        {/** End Default background from theme*/}


        <div className="primaryHeader">
          <Row>
            <Col xs={24} sm={9} md={12} lg={12} style={{ display: 'flex', alignItems: 'center' }}>
              <div className="logoContainer">
                <img src={`${process.env.PUBLIC_URL}/image/${dfv.clientCompanyLogo}`} style={{ 'width': '120px' }} alt="" />
              </div>
            </Col>
            <Col xs={24} sm={15} md={12} lg={12} className="text-right" style={{ display: 'flex', alignItems: 'center', justifyContent: 'flex-end', height: '53px' }}>



              <div className="bar-foot">
                <Notifications/>
                <div>
                  <Dropdown overlay={menu} placement="bottomRight" trigger={['click']}>
                    <a className="fs-13" href="#/">
                      <span className="p-r-10">{pd ? pd.first_name+" "+pd.last_name : ud.first_name+" "+ud.last_name}</span>
                      <Avatar size={35} icon="user" src={profile_image}/>
                      <i className="fa fa-caret-down p-l-10"></i>
                    </a>
                  </Dropdown>
                </div>
              </div>




            </Col>
          </Row>
        </div>
      </div>
    );//End return
  }//End render
}//End class

export default connect(mapStateToProps, mapDispatchToState)(withRouter(PrimaryHeader));
