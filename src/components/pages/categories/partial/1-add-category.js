import React, { Component } from 'react';
import { Row, Col, Form, Input, Button, message, Spin } from 'antd';
import Services from '../../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../../store/mapStateToProps';
import mapDispatchToState from '../../../../store/action';

const FormItem = Form.Item;
const { TextArea } = Input;

class Category extends Component {
	state = {
		loader_post: false,
		loader_get: false,
		data: null,
		edit_id : '',

	}

	addCategory = (e) => {
		e.preventDefault();
		this.props.form.validateFields((err, values) => {
			if (err) { return false; }
			this.setState({ loader_post: true });
			let id = this.state.edit_id;
			Services.http('post', 'categories/post/index.php?id='+id, values).then(res => {
				this.setState({ loader_post: false, edit_id : '' });
				if (res && res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				message.success("Category has been "+(id ? 'updated' : 'added')+" successfully");
				this.props.form.resetFields();
				this.getData();
			});
		});//End form properties
	}//End function

	getData = () => {
		this.setState({ loader_get: true });
		Services.http('get', 'categories/get/index.php').then(res => {
			this.setState({ loader_get: false });
			if (res) {
				if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ data: res.data });
				this.props.pass_category(null);
			}//End if condition
		});
	}//End function

	edit_data = (data,index) => {
		this.setState({edit_id : data.id}, () => {
			let tempData = this.state.data;
			//Reset all status
			tempData.forEach(item => {
				item['passStatus'] = false;
				item['editStatus'] = false;
			});
			tempData[index]['editStatus'] = true;
			this.setState({data : tempData});
			this.props.form.setFieldsValue({name : data.name,description : data.description});
		});
	}//End function

	pass_for_sub_category = (data,index) => {
		let tempData = this.state.data;
		//Reset all status
		tempData.forEach(item => {
			item['passStatus'] = false;
			item['editStatus'] = false;
		});
		tempData[index]['passStatus'] = true;
		this.setState({data : tempData});
		this.props.pass_category(data);
	}//End function


	getCategoryList = (data) => {
		return data.map((item, i) => {
				return (
					<React.Fragment key={i}>
						<div className={
								(item.editStatus ? "btn editBar" : (item.passStatus ? "btn passBar" : "btn"))
							} onClick={() => this.pass_for_sub_category(item,i)}>
							<div className="fs-14 fw-bold lh-1-4">{item.name}</div>
							<div className="fs-12 lh-1-2">{item.description}</div>
							<div className="fs-11 m-t-5">{item.insert_date}, {item.insert_time}</div>
						</div>
						<div className="edit-link">
							<div onClick={() => this.edit_data(item,i)}>Edit</div>
							{/* <button onClick={() => this.edit_data(item)}>Click</button> */}
						</div>
					</React.Fragment>
				)//End return
		});//End map
	}//End function


	render() {
		const { getFieldDecorator } = this.props.form;
		return (
			<div>
				<Row gutter={20}>
					<Col lg={12} md={12} sm={24} xs={24}>
						<Form className="form-style-1" onSubmit={this.addCategory}>
							<FormItem label="Category Name" className="m-b-5-imp" hasFeedback>{getFieldDecorator('name', { rules: [{ required: true, message: 'Please input category name' }], })(<Input placeholder="Please type category name" />)}</FormItem>
							<FormItem label="Description" className="m-b-5-imp" hasFeedback>{getFieldDecorator('description', { rules: [{ required: false, message: 'Please type some decription' }], })(
								<TextArea rows={4} placeholder="Please type some description" />
							)}</FormItem>
							<hr className="hr m-t-17 m-b-17" />
							<div className="text-right">
								<Button className="abtn-primary w-full" size="large" type="primary" htmlType="submit" loading={this.state.loader_post}>
									{this.state.edit_id ? 'Update Category' : 'Add New Category'}
								</Button>
							</div>
						</Form>
					</Col>
					<Col lg={12} md={12} sm={24} xs={24}>
						<p className="m-b-4" style={{ 'color': '#000000d9' }}>Categories List:</p>
						<Spin spinning={this.state.loader_get} tip="Loading...">
							<div className="cat-list" id="scroll-style-1">
								{this.state.data && this.getCategoryList(this.state.data)}
							</div>
						</Spin>
					</Col>
				</Row>
			</div>
		);//End return
	}//End render
	componentDidMount() {this.getData();}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(Category));