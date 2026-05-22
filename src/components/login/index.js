import React, { Component } from 'react';
import { Form, Button, Row, Col, Icon } from 'antd';
import { connect } from 'react-redux';
import mapStateToProps from '../../store/mapStateToProps';
//import MaterialInputWrapper from './material-style-input';
//import MaterialInput from 'antd-material-input';
import MaterialInput from '../externalComponents/antd-material-input';
import Services from '../services';
import ForgetPassword from './forget-password';

const FormItem = Form.Item;

class Login extends Component {

  constructor(props) {
    super(props);
    this.state = { loader: false, forgetPassword : false };
    this.lsnu = this.props.store_values.localStorageNameUser;
  }//End constructor



  handleSubmit = (e) => {
    e.preventDefault();
    this.props.form.validateFields((err, values) => {
      if(err){return false}//End if condition
      this.setState({loader : true});
      Services.http('post','login/index.php',values).then(res => {
        this.setState({loader : false});
        if(res){
          Services.setUserData(this.lsnu,res.data);
          this.props.history.push(process.env.PUBLIC_URL + '/app/dashboard/');
        }//End if condition
      });
    });//End form properties
    
  }//End handleSubmit


  render() {
    const { getFieldDecorator } = this.props.form;
    const dfv = this.props.store_values.client;
    const dfvBrand = this.props.store_values.brand;
    return (
      <div className="login-container">
          
      <Row className="m-b-50 bg-1100">
        <Col lg={8} md={24} sm={24} xs={24} className="center-1100"> 
          <a href={dfv.clientCompanyWebLink} target="_blank" rel="noopener noreferrer">
            <img src={`${process.env.PUBLIC_URL}/image/${dfv.clientCompanyLogo}`} width="150px" alt=""/>
          </a>
        </Col>
        <Col lg={16} md={24} sm={24} xs={24}>
          <div className="brank-links center-1100">
            <a href={dfv.clientCompanyWebLink} target="_blank" rel="noopener noreferrer">
              <Icon type="global" className="fs-20"/>&nbsp;&nbsp;{dfv.clientCompanyName} Web Site
            </a>
            <a href={dfvBrand.brandWebAbourtUs} target="_blank" className="round" rel="noopener noreferrer">
              <Icon type="swap-right" className="fs-20"/>&nbsp;&nbsp;About us
            </a>
            <a href={dfvBrand.brandWebContactUs} target="_blank" rel="noopener noreferrer">
              <Icon type="contacts" className="fs-20" />&nbsp;&nbsp;Contact us
            </a>
          </div>
        </Col>
      </Row>
      

      {this.state.forgetPassword ? <ForgetPassword onStateChange={() => this.setState({forgetPassword : false})}/> : 
        <span>
          <div className="login-content">
            <h1>Login</h1>
            <p>Welcome, Login to access the Sweet Job Management System</p>
            <p>Did you <a href="/#/login" onClick={() => this.setState({forgetPassword : true})}>forget your password?</a></p>
          </div>
          <div className="form-container" style={{'border':'none',background:'transparent'}}>
            <Form className="form" onSubmit={this.handleSubmit}>
              <FormItem>{getFieldDecorator('username', {rules: [{required: true, message: 'Please input username'}],})(
                <MaterialInput 
                  placeholder="Username"
                  preIcon="user"
                  color={dfv.accentColor1}
                />
              )}</FormItem>
              <br/>
              <FormItem>{getFieldDecorator('password', {rules: [{required: true, message: 'Please input password'}],})(
                <MaterialInput 
                  type="password"
                  placeholder="Password"
                  preIcon="lock"
                  color={dfv.accentColor1}
                />
              )}</FormItem>
              
              <Button className="m-t-30" style={{'background':dfv.accentColor1}} htmlType="submit" type="primary" loading={this.state.loader}>
                {this.state.loader ? 'Continue' : <div className="flex-c"><Icon type="right-circle" className="fs-20" /> &nbsp;&nbsp;Continue</div>}
              </Button>
            </Form>
          </div>
        </span>
      }  
        <br/><br/><br/><br/>
        <div className="footer">
        <Row>
          <Col lg={14} md={14} sm={24} xs={24}> 
            <div className="m-t-8 center-1100">&copy; {Services.getCurrentYear()} <a href={dfvBrand.productWebLink} target="_blank" rel="noopener noreferrer">{dfvBrand.productName}</a>. All Rights Reserved.</div>
          </Col>
          <Col lg={10} md={10} sm={24} xs={24} className="text-right center-1100">
            Design and developed by &nbsp;
            <a href={dfvBrand.brandWebLink} target="_blank" rel="noopener noreferrer">
              <img src={`${process.env.PUBLIC_URL}/image/${dfvBrand.brandLogo}`} width="100px" alt=""/>
            </a>
          </Col>
        </Row>
        </div>

      </div>/* End  login-container*/
    );//End return
  }//End render
}//End class


export default connect(mapStateToProps)(Form.create()(Login));  