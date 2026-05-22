import React, { Component } from 'react';
import { Form, Input, Button, Tree, Checkbox, message, Spin } from 'antd';
import Services from '../../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../../store/mapStateToProps';
import mapDispatchToState from '../../../../store/action';

const FormItem = Form.Item;
const DirectoryTree = Tree.DirectoryTree;
const { TreeNode } = Tree;

class SubCategory extends Component {

    state = {
        loader: false,
        loader_get: false,
        data : null,
        allowEdit : false,
        edit_id : '',
        edit_name : null
    }
    
	addSubCategory = (e) => {
		e.preventDefault();
		this.props.form.validateFields((err, values) => {
			if (err) { return false; }

			this.setState({ loader: true });
            let id = this.state.edit_id;
            if(!id){values.category_ref_id = this.props.cat_data.id;}
			Services.http('post', 'sub-categories/post/index.php?id='+id, values).then(res => {
				this.setState({ loader: false});
				if (res && res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				message.success("Sub category has been "+(id ? 'updated' : 'added')+" successfully");
                this.setState({edit_name : null, edit_id : ''});
                this.props.form.resetFields();
                this.getData();
            });
            
		});//End form properties
	}//End function

	getData = () => {
		this.setState({ loader_get: true });
		Services.http('get', 'sub-categories/get/index.php').then(res => {
			this.setState({ loader_get: false });
			if (res) {
                if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
				this.setState({ data: res.data });
			}//End if condition
		});
	}//End function

	getSubCategoryList = (data) => {
		return data.map((item, i) => {
				return (
                    <TreeNode title={item.name} key={"parent=>"+i}>
                        {item.sub_cat && 
                            item.sub_cat.map((it,a) => {
                                return(
                                    <TreeNode title={it.name} key={i+"=>"+a+"=>"} isLeaf />
                                )
                            })
                        }
                    </TreeNode>
				)//End return
		});//End map
	}//End function

    onEditMod = () => {
        this.setState({allowEdit : !this.state.allowEdit}, () => {
            if(this.state.allowEdit === false){
                this.setState({edit_name : null, edit_id : ''});
                this.props.form.resetFields();
            }//End if condition
        });
    }//End function

    treeViewOnSelect = (keys, event) => {
        if(this.state.allowEdit){
            keys = keys[0];
            let split_data = keys.split('=>');
            //If clicked on main category then don't do any thing
            if(split_data[0] === 'parent'){
                this.setState({edit_name : null, edit_id : ''});
                this.props.form.resetFields();
                return false;
            }//End if condition

            let p_ind = split_data[0];
            let c_ind = split_data[1];

            this.setState({
                edit_name : this.state.data[p_ind].name,
                edit_id : this.state.data[p_ind].sub_cat[c_ind].id
            });
            this.props.form.setFieldsValue({name : this.state.data[p_ind].sub_cat[c_ind].name});
        }//End if condition
    };

    render() {
        const { getFieldDecorator } = this.props.form;
        const data = this.state.edit_name || (this.props.cat_data ? this.props.cat_data.name : '');
        return (
            <div>
                <p className="m-b-4" style={{ 'color': '#000000d9' }}>Sub Categories:</p>
                <p className="m-b-8">
                {this.state.edit_name ? 'Edit to ' : 'Add to '}
                <b>{(data ? '"'+data+'"' : '')}</b></p>
                <Form className="form-style-1" onSubmit={this.addSubCategory}>
                    <span className="ant-group-field-btn">
                        <FormItem className="m-b-5-imp" hasFeedback>{getFieldDecorator('name', { rules: [{ required: true, message: 'Please input category name' }], })(<Input placeholder="Please type category name" disabled={!data}/>)}</FormItem>
                        <Button className="abtn-primary" type="primary" htmlType="submit" loading={this.state.loader}>
                            {this.state.edit_id ? 'Update' : 'Add'}
                        </Button>
                    </span>
                </Form>


                <p className="m-b-4" style={{ 'color': '#000000d9' }}>
                    Categories Tree View:
                    <span className="float-r"><Checkbox onChange={() => this.onEditMod()}>Edit Mod</Checkbox></span>
                </p>
                <Spin spinning={this.state.loader_get} tip="Loading...">
                    <DirectoryTree onSelect={this.treeViewOnSelect}>
                        {this.state.data && this.getSubCategoryList(this.state.data)}
                    </DirectoryTree>
                </Spin>

            </div>
        );//End return
    }//End render
	componentDidMount() {
		this.getData();
	}//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(SubCategory));