import React, { Component } from 'react';
import {NavLink} from 'react-router-dom';
import $ from 'jquery';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import { Icon } from 'antd';
import './secondary-header-styles.less';



class SecondaryHeader extends Component{

  state = {changeStatus : false}

  getParentActiveClass = (id) => {
    setTimeout(() => {
      let a = $('#'+id+' > div > ul').find('.active').length;
      if(a){
        $('#'+id+' > a').addClass('active');
      }else{
        $('#'+id+' > a').removeClass('active');
      }//End if condition

      $('#'+id+' > div').addClass('hide-dropdown-on-click');
      setTimeout(() => {
        $('#'+id+' > div').removeClass('hide-dropdown-on-click');
      },500)
    },100);
  }//End function

  checkAllDropDownForActiveClass = () => {
    let idsCount = 3;
    for(var i = 0;i < idsCount;i++){this.getParentActiveClass('ddl_'+(i+1));}//End for
  }//End function

  //For change on click
  componentWillUpdate(){this.checkAllDropDownForActiveClass();}//End componentWillUpdate
  //For first time load
  componentDidMount(){this.checkAllDropDownForActiveClass();}//End componentDidMount
  //In order to call 'componentWillUpdate' for calling 'checkAllDropDownForActiveClass'
  changeUpdateStatus = () => {
    //alert('asdf');
    $('#menu').prop('checked', false); // Unchecks it
    this.setState({changeStatus : !this.state.changeStatus})
  }


  render(){
    var $window = $(window);
    $window.resize(function resize(){
    if($window.width() < 991){
      $('#navigation').addClass('navigationMenuMob');
      $('#navigation').removeClass('navigationMenu');
      $(".icon").css("display","block");
    } else {
      $('#navigation').addClass('navigationMenu');
      $('#navigation').removeClass('navigationMenuMob');
      $(".icon").css("display","none");
    }//End if condition
  }).trigger('resize');

    const dfv = this.props.store_values.client;
    return(
      <div className="secondaryHeader">

          {/** Default menuLink.active:after from theme*/}
          <style>{`.menuLink.active:after{border-bottom: 4px solid ${dfv.accentColor2};}`}</style>
          {/** End Default menuLink.active:after from theme*/}
          
          <label htmlFor="menu" className="icon"><i className="fa fa-bars"></i></label> 
          <input type="checkbox" id="menu"/>

          <ul id="navigation" className="navigationMenu">
            <li>
              <NavLink exact to="/app/dashboard" className="menuLink" onClick={() => this.changeUpdateStatus()}>
                <Icon className="menuIcon" type="appstore" />
                Dashboard
              </NavLink>
            </li>
            <li className="dropdown" id="ddl_1">
              <NavLink exact to="#" className="menuLink">
                <Icon className="menuIcon" type="solution" />
                Jobs <i className="bottomIcon fa fa-caret-down"/>
              </NavLink>

              <div className="dropdownMenu" onClick={() => this.changeUpdateStatus()}>
                <ul>
                  <li>
                    <NavLink exact to="/app/job-form">
                      <Icon type="file-add" />&nbsp; Add New Job
                    </NavLink>
                  </li>
                  <li>
                    <NavLink exact to="/app/job-logs">
                      <i className="fa fa-list-alt"/>&nbsp; View Logs
                    </NavLink>
                  </li>
                </ul>
              </div>

            </li>
            <li className="dropdown" id="ddl_2">
              <NavLink exact to="#" className="menuLink">
                <Icon className="menuIcon" type="tool" />
                Technician <i className="bottomIcon fa fa-caret-down"/>
              </NavLink>
              
              <div className="dropdownMenu" onClick={() => this.changeUpdateStatus()}>
                <ul>
                  <li>
                    <NavLink exact to="/app/technician-form">
                      <i className="fa fa-user-plus"/>&nbsp; Add New Technician
                    </NavLink>
                  </li>
                  <li>
                    <NavLink exact to="/app/technician-logs">
                      <i className="fa fa-list"/>&nbsp; View List
                    </NavLink>
                  </li>
                </ul>
              </div>

            </li>
            <li>
              <NavLink to="/app/categories" className="menuLink" onClick={() => this.changeUpdateStatus()}>
                <Icon className="menuIcon" type="cluster" />
                Categories
              </NavLink>
            </li>
            <li className="dropdown" id="ddl_3">
              <NavLink exact to="#" className="menuLink">
                <i className="menuIcon fa fa-cubes"/>
                Items <i className="bottomIcon fa fa-caret-down"/>
              </NavLink>
              
              <div className="dropdownMenu" onClick={() => this.changeUpdateStatus()}>
                <ul>
                  <li>
                    <NavLink exact to="/app/item-form">
                      <i className="fa fa-cube"/>&nbsp; Add New Item
                    </NavLink>
                  </li>
                  <li>
                    <NavLink exact to="/app/item-logs">
                      <i className="fa fa-th-list"/>&nbsp;  View List
                    </NavLink>
                  </li>
                </ul>
              </div>

            </li>
            <li>
              <NavLink to="/app/reports" className="menuLink" onClick={() => this.changeUpdateStatus()}>
                <Icon className="menuIcon" type="database" />
                Reports
              </NavLink>
            </li>
          </ul>

      </div>
    )//End return
  }//End render
}//End class

export default connect(mapStateToProps)(SecondaryHeader);