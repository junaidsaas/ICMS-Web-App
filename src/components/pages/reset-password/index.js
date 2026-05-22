import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Form, Input, Row, Col, Button, message } from 'antd';
import Services from '../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import './reset-password-styles.css';

const FormItem = Form.Item;

class ResetPassword extends Component {

	constructor(props) {
        super(props);
        this.lsnu = this.props.store_values.localStorageNameUser;
        this.state  = {
            ud : Services.getUserData(this.lsnu),
            confirmDirty: false,
            loader : false
        }//End state
	}
    handleConfirmBlur = (e) => {
        const value = e.target.value;
        this.setState({ confirmDirty: this.state.confirmDirty || !!value });
    }//End function

    compareToFirstPassword = (rule, value, callback) => {
        const form = this.props.form;
        if (value && value !== form.getFieldValue('new_password')) {
            callback('Two passwords that you enter is inconsistent!');
        } else { callback(); }
    }//End function

    validateToNextPassword = (rule, value, callback) => {
        const form = this.props.form;
        if (value && this.state.confirmDirty) { form.validateFields(['confirm_password'], { force: true }); }
        callback();
    }//End function

    signOut = () => {
        this.props.history.push(process.env.PUBLIC_URL+'/login');
        localStorage.removeItem(this.lsnu);
        setTimeout(()=>{this.props.changeStateToReducer('profile_data',null);},1000);
    }//End function

	submitForm = (e) => {
		e.preventDefault();
		this.props.form.validateFieldsAndScroll((err, values) => {
			if (err) { return false; }
			this.setState({ loader: true });
			values.id = this.state.ud.id;
			Services.http('post', 'reset-password/index.php', values).then(res => {
				this.setState({ loader: false });
				if (res) {
					if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
                    message.success('Your password has been reset successfully');
                    this.props.form.resetFields();
                    this.signOut();
				}//End if condition
			});
		});//End form properties
	}//End function


	render() {
		const { getFieldDecorator } = this.props.form;
		return (
			<div>
				<PHeader title="Reset Password" breadcrumb={[{ label: 'Reset Password' }]} />

				<Row gutter={20}>
					<Col lg={19} md={19} sm={24} xs={24}>

                    <Form className="form-container form-style-1" onSubmit={this.submitForm}>
                        <Row>
                            <Col lg={2} md={2} sm={24} xs={24}></Col>
                            <Col lg={16} md={16} sm={24} xs={24}>

                                <Row>
                                    <Col lg={8} md={8} sm={24} xs={24} className="resetPasswordFormLable requiredStarik">
                                        Current Password :
                                    </Col>
                                    <Col lg={16} md={16} sm={24} xs={24}>
                                        <FormItem>{getFieldDecorator('current_password', { rules: [{ required: true, message: 'Please input your current password!' }], })(<Input type="password" placeholder="Please type current password" />)}</FormItem>
                                    </Col>
                                </Row>
                                <br />
                                <Row>
                                    <Col lg={8} md={8} sm={24} xs={24} className="resetPasswordFormLable requiredStarik">
                                        New Password :
                                    </Col>
                                    <Col lg={16} md={16} sm={24} xs={24}>
                                        <FormItem>{getFieldDecorator('new_password', { rules: [{ required: true, message: 'Please input new password!' }, { validator: this.validateToNextPassword }], })(<Input type="password" placeholder="Please type new password" />)}</FormItem>
                                    </Col>
                                </Row>
                                <br />
                                <Row>
                                    <Col lg={8} md={8} sm={24} xs={24} className="resetPasswordFormLable requiredStarik">
                                        Confirm Password :
                                    </Col>
                                    <Col lg={16} md={16} sm={24} xs={24}>
                                        <FormItem>{getFieldDecorator('confirm_password', { rules: [{ required: true, message: 'Please confirm your password!' }, { validator: this.compareToFirstPassword }], })(<Input type="password" onBlur={this.handleConfirmBlur} placeholder="Please type confirm password" />)}</FormItem>
                                    </Col>
                                </Row>
                                <br />
                                <div className="text-right">
                                    <Button type="primary" htmlType="submit" size="large" loading={this.state.loader}>Reset Password</Button>
                                </div>

                            </Col>
                            <Col lg={6} md={6} sm={24} xs={24}></Col>
                        </Row>
                    </Form>




					</Col>
					<Col lg={5} md={5} sm={24} xs={24}>
						<h3>Related links</h3>
						<p className="m-0"><a href="#/app/user-profile">Edit Profile</a></p>
						<p className="fs-12">You can edit your profile</p>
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
			</div>
		);//End return
	}//End render
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(ResetPassword));