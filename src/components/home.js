import React, { Component }from "react";
import Loadable from 'react-loadable';
import { HashRouter, Route, Switch} from "react-router-dom";
import ScrollToTop from 'react-router-scroll-top'
// import axios from 'axios';
// import { message } from 'antd';
import {connect} from 'react-redux';
import mapStateToProps from '../store/mapStateToProps';
//Importing Components
import PrimaryHeader from './mutual/header/primary-header';
import SecondaryHeader from './mutual/header/secondary-header';
import ScreenLoader from './externalComponents/screen-loader';
import Footer from './mutual/footer/footer';
import SessionExpiredLoginScreen from './externalComponents/antd-session-expired-login-screen';


//Importing with loader
function Loading({ error }){
  if(error){console.log(error);return 'Oh nooess!';} else {return <ScreenLoader active={true}>Loading,<br/>Please wait...</ScreenLoader>;}
}//End function

//Importing page components
const Dashboard = Loadable({loader: () => import('./pages/dashboard'),loading: Loading});
const ComplaintForm = Loadable({loader: () => import('./pages/complaint/form'),loading: Loading});
const ComplaintLogs = Loadable({loader: () => import('./pages/complaint/logs'),loading: Loading});
const TechnicianForm = Loadable({loader: () => import('./pages/technician/form'),loading: Loading});
const TechnicianLogs = Loadable({loader: () => import('./pages/technician/logs'),loading: Loading});
const Categories = Loadable({loader: () => import('./pages/categories'),loading: Loading});
const ItemForm = Loadable({loader: () => import('./pages/items/form'),loading: Loading});
const ItemLogs = Loadable({loader: () => import('./pages/items/logs'),loading: Loading});
const Reports = Loadable({loader: () => import('./pages/reports'),loading: Loading});
const UserProfile = Loadable({loader: () => import('./pages/user-profile'),loading: Loading});
const ResetPassword = Loadable({loader: () => import('./pages/reset-password'),loading: Loading})

const _404 = Loadable({loader: () => import('./pages/404'),loading: Loading});

class MainApp extends Component{

  constructor(props){
    super(props);
    this.lsnu = this.props.store_values.localStorageNameUser;
  }//End constructor

  componentDidMount(){
    
    let lsnu = localStorage.getItem(this.lsnu)
    if(!lsnu){this.props.history.push(process.env.PUBLIC_URL+'/login');}

    this.interval = setInterval(() => {
      if(!localStorage.getItem(this.lsnu)){
        clearInterval(this.interval);
        this.props.history.push(process.env.PUBLIC_URL+'/login');
      }//End if condition
    },1000);
  }//End componentDidMount



  render(){
    return(
    
      <div>

          {/* <ScreenLoader active={true}>Loading application,<br/>Please wait...</ScreenLoader> */}

          <SessionExpiredLoginScreen show={this.props.store_values.showLoginScreen}/>
          <HashRouter>
            <div>
              <header>
                <PrimaryHeader/>
                <SecondaryHeader/>
              </header>
              <div className="app-container">
                <ScrollToTop>
                  <Switch>

                    <Route exact path={`${process.env.PUBLIC_URL}/`} component={Dashboard}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/dashboard`} component={Dashboard}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/job-form`} component={ComplaintForm}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/job-form/:id`} component={ComplaintForm}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/job-logs`} component={ComplaintLogs}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/technician-form`} component={TechnicianForm}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/technician-form/:id`} component={TechnicianForm}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/technician-logs`} component={TechnicianLogs}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/categories`} component={Categories}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/item-form`} component={ItemForm}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/item-form/:id`} component={ItemForm}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/item-logs`} component={ItemLogs}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/reports`} component={Reports}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/user-profile`} component={UserProfile}/>
                    <Route exact path={`${process.env.PUBLIC_URL}/app/reset-password`} component={ResetPassword}/>
                    <Route path={`${process.env.PUBLIC_URL}/app/*`} component={_404}></Route>

                  </Switch>
                </ScrollToTop>
              </div>
              <Footer/>
            </div>
          </HashRouter>
        {/* } */}
      </div>
    
    )//End render
  }//End Render
}//End class



export default connect(mapStateToProps)(MainApp);
