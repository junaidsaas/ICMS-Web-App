import React, { Component } from 'react';
import {HashRouter, Route,  Switch} from 'react-router-dom';
import { connect } from 'react-redux';
import mapStateToProps from '../store/mapStateToProps';
import mapDispatchToState from '../store/action';
import BlockComponent from '../components/externalComponents/block-app-component';
import Firestore from './firestore';

//Importing Components
import Login from './login/';
import MainApp from './home';
import _404 from './404';

class App extends Component{
  _isMounted = false;

  constructor(props) {
    super(props);

    this.state = {
      loader_brand : false,
      loader_client : false
    }
  }


  componentDidMount(){
    this._isMounted = true;
    const db = Firestore.firestore();

    //Getting client details
    //if (this._isMounted) {this.setState({loader_brand : true});}
    db.collection('technorama').doc('client-details').onSnapshot(res => {
      var data = res.data();
      if(data){
        this.props.changeStateToReducer('client',res.data());//Update local storage data
        //console.log(this.props.store_values.client);
      }
      //if (this._isMounted) {this.setState({loader_brand : false});}
    }, (error) => {console.log('Error!', error);this.setState({loader_brand : false});})

  
    //Getting brand details
    //if (this._isMounted) {this.setState({loader_client : true});}
    db.collection('brand').doc('yushin-cms').onSnapshot(res => {
      var data = res.data();
      if(data){
        this.props.changeStateToReducer('brand',res.data());//Update local storage data
        //console.log(this.props.store_values.brand);
      }
      //if (this._isMounted) {this.setState({loader_client : false});}
    }, (error) => {console.log('Error!', error);this.setState({loader_client : false});})
  
  }//End componentDidMount
  componentWillUnmount () {
    this._isMounted = false;
  }


  render(){
    const clientData = this.props.store_values.client;
    return (
      <HashRouter>
        <div>
          {/* <ScreenLoader active={st.loader_brand || st.loader_client}>Loading application,<br/>Please wait...</ScreenLoader> */}
          {/* {(!st.loader_brand && !st.loader_client) &&  */}
            <span>
              {!clientData.appBlock ? 
                <Switch>
                  <Route exact path={`${process.env.PUBLIC_URL}/`} component={MainApp}></Route>
                  <Route exact path={`${process.env.PUBLIC_URL}/login`} component={Login}></Route>
                  <Route path={`${process.env.PUBLIC_URL}/app/:path`} component={MainApp}></Route>
                  <Route path={`${process.env.PUBLIC_URL}/*`} component={_404}></Route>
                </Switch>
                : <BlockComponent title={clientData.blockTitle} msg={clientData.blockMsg} image={clientData.blockImage}/>
              }
            </span>
          {/* } */}
        </div>
      </HashRouter>
    )//end Return
  }//end render

}//End class
export default connect(mapStateToProps,mapDispatchToState)(App);