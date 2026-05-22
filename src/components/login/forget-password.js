import React, { Component } from 'react';
import { Form, Button, Icon, notification } from 'antd';
import { connect } from 'react-redux';
import mapStateToProps from '../../store/mapStateToProps';
import MaterialInput from '../externalComponents/antd-material-input';
import Services from '../services';

const FormItem = Form.Item;

class ForgetPassword extends Component {
	
	state = { loader: false};

	handleSubmit = (e) => {
    e.preventDefault();
    this.props.form.validateFields((err, values) => {
      if(err){return false}//End if condition
			this.setState({loader : true});
			values.requiredData = {...this.props.store_values.brand, ...this.props.store_values.client};
      Services.http('post','login/forget-password.php',values).then(res => {
        this.setState({loader : false});
        if(res){
          notification['success']({
            message: res.title,
            description: res.msg,
            duration: 10,
					});
					this.props.onStateChange();
        }//End if condition
      });
		});//End form properties
	}//End handleSubmit


	render() {
		const { getFieldDecorator } = this.props.form;
		const dfv = this.props.store_values.client;
		return (
			<div>
				<div className="login-content">
					<h1>Forget Password</h1>
					<p>Please provide registered email address to receive your password.</p>
					<p>Go to <a href="/#/login" onClick={() => this.props.onStateChange()}>login form.</a></p>
				</div>
				<div className="form-container" style={{'border':'none',background:'transparent'}}>

					<Form className="form" onSubmit={this.handleSubmit}>
						<FormItem>{getFieldDecorator('email', {rules: [{type: 'email', message: 'The input is not valid E-mail!'},{required: true, message: 'Please input your email'}],})(
							<MaterialInput 
								placeholder="Email address"
								postIcon="mail"
								color={dfv.accentColor1}
							/>
						)}</FormItem>
						
						<Button className="m-t-30" style={{'background':dfv.accentColor1}} htmlType="submit" type="primary" loading={this.state.loader}>
							{this.state.loader ? 'Send Password' : <div className="flex-c"><Icon type="inbox" className="fs-20" /> &nbsp;&nbsp;Send Password</div>}
						</Button>
					</Form>

				</div>
			</div>
		);
	}
}

export default connect(mapStateToProps)(Form.create()(ForgetPassword));