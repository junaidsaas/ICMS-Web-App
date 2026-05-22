import React, { Component } from 'react';
import { Row, Col, Form, Select, Modal, Button, Avatar, message, Icon, Popconfirm } from 'antd';
import Services from '../../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../../store/mapStateToProps';
import mapDispatchToState from '../../../../store/action';

const FormItem = Form.Item;
const Option = Select.Option;


class AssignTechnicianModal extends Component {

	state = {
        loader: false,
        details : {},
        selected_id : null
	}//End state

    getTechnicianProfileImage = (e) => {
        //console.log(e);
        this.setState({details : {}, selected_id : null});
        for(var i = 0; i < this.props.data.length; i++){
            if(this.props.data[i].id === e){
                this.setState({details : this.props.data[i], selected_id : e});
                break;
            }//End if condition
        }//End for loop
    }//End function


    submitForm = (e) => {
		e.preventDefault();
		this.props.form.validateFields((err, values) => {
            if (err) { return false; }
            this.setState({ loader: true });
            values.id = this.props.complaint_data.id;
            values.c_number = this.props.complaint_data.complaint_number;
            values.item = this.props.complaint_data.item;
            values.requiredData = {...this.props.store_values.brand, ...this.props.store_values.client};
			Services.http('post', 'complaint/post/assign_technician.php',values).then(res => {
				this.setState({ loader: false });
				if (res) {
					if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
					message.success("Technician has been "+(this.props.reassign ? "updated" : "assigned")+" successfully");
                    this.props.form.resetFields();
                    this.props.getData();
                    this.props.onClose();
				}//End if condition
			});
        });//End form properties
    }//End function



    render() {
        const data = this.props.data;
        const { getFieldDecorator } = this.props.form;
        return (
            <div>
                <Modal
                    width={600}
                    centered
                    maskClosable={false}
                    title={`${this.props.reassign ? 'Re-assign new' : 'Assign'} Technician to Job Number (${this.props.complaint_data.complaint_number})`}
                    visible={this.props.show}
                    onCancel={() => this.props.onClose()}
                    footer={[
                        this.props.reassign ? 
                        <Popconfirm key="submit" title="Are you sure to update technician?" onConfirm={this.submitForm} okText="Yes" cancelText="No">
                            <Button type="primary" size="large" loading={this.state.loader} >
                                {this.props.reassign ? 'Update' : 'Assign'}
                            </Button>
                        </Popconfirm>
                        : 
                        <Button key="submit" type="primary" size="large" loading={this.state.loader} onClick={this.submitForm}>
                            {this.props.reassign ? 'Update' : 'Assign'}
                        </Button>
                        
                    ]}
                >
                    <Form className="form-container form-style-1">
                        <Row gutter={20}>
                            <Col lg={12} md={12} sm={24} xs={24}>
                                <Avatar shape="square" size={243} src={this.state.details.db_image} style={{ width:'243px', height:'276px', backgroundColor: '#959fa7', fontSize : '20px', border: '1px solid #e8e8e8' }}>No Image</Avatar>
                                <br/><br/>
                            </Col>
                            <Col lg={12} md={12} sm={24} xs={24}>
                                <FormItem label="Select Technician" hasFeedback>{getFieldDecorator('technician_ref_id',{initialValue: "", rules: [{required: true, message: 'Please select technician from list'}]})(
                                    <Select
                                        onChange={ (e) => this.getTechnicianProfileImage(e)}
                                        showSearch optionFilterProp="children"
                                        filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
                                    >
                                        <Option value="">-Select-</Option>
                                        {data.length > 1 && 
                                            data.map((item,i) => {
                                                return(<Option key={i} value={item.id}>{item.name}</Option>)
                                            })
                                        }
                                    </Select>
                                )}</FormItem>
                                
                                {this.state.selected_id ?
                                    <span>
                                        <p><b>Contact Number: </b><br/>{this.state.details.contact_number}</p>
                                        <p><b>Email: </b><br/>{this.state.details.email}</p>
                                        <p><b>Address: </b><br/>{this.state.details.address}</p>
                                    </span>
                                    : 
                                    <div className="flex-c-m h-177">
                                        <Icon className="fs-100" style={{color:'#ececec'}} type="upload" />
                                    </div>
                                }

                            </Col>
                        </Row>
                        <hr className="hr m-b-20"/>
                        
                            {this.props.reassign ? 
                                <div className="fs-12"><b>Note: </b> After update / re-assign technician a new email will be shoot to new technician if email is available.</div>
                                :
                                <div className="text-center fs-12"><b>Note: </b> After assigning technician job status will be changed as <b>Work In Progress</b></div>
                            }
                            
                        
                    </Form>
                </Modal>
            </div>
        );//End return
    }//End render
    componentWillReceiveProps(nextProps){
        if(this.props.complaint_data !== nextProps.complaint_data){
            this.props.form.resetFields();
            this.setState({selected_id : null, details : {}});
        }//End if condition

        if(this.props.reassign !== nextProps.reassign){

            if(nextProps.reassign){
                let technician_id = nextProps.complaint_data.technician_ref_id;
                this.props.form.setFieldsValue({technician_ref_id: technician_id},() => {
                    this.getTechnicianProfileImage(technician_id);
                });
            }//End if condition
        }//End if condition
    }//End componentWillReceiveProps
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(AssignTechnicianModal));