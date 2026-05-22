import React, { Component } from 'react';
import { Form, Input, Modal, Button, message } from 'antd';
import Services from '../../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../../store/mapStateToProps';
import mapDispatchToState from '../../../../store/action';

const FormItem = Form.Item;
const { TextArea } = Input;

class TechnicianRemarksModel extends Component {

  state = {
    loader: false
  }//End state

  submitForm = (e) => {
    e.preventDefault();
    this.props.form.validateFields((err, values) => {
      if (err) { return false; }
      this.setState({ loader: true });
      values.id = this.props.data.id;
      Services.http('post', 'complaint/post/technician_remarks.php', values).then(res => {
        this.setState({ loader: false });
        if (res) {
          if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
          message.success(`Technician Remarks ${this.props.technician_note ? 'updated' : 'added'} successfully`);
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
          title={`${this.props.data.technician} Remarks - (Technician)`}
          visible={this.props.show}
          onCancel={() => this.props.onClose()}
          footer={!this.props.showData && [
            <Button key="submit" type="primary" size="large" loading={this.state.loader} onClick={this.submitForm}>
              {data.technician_note ? 'Update' : 'Add'}
            </Button>
          ]}
        >
          {this.props.showData ?
            <div className="form-container">{data.technician_note}</div> :
            <Form className="form-style-1">
              <FormItem label="Remarks" hasFeedback>{getFieldDecorator('technician_note', { initialValue: data.technician_note, rules: [{ required: true, message: 'Please type technician remarks' }] })(
                <TextArea rows={8} />
              )}</FormItem>
            </Form>
          }
        </Modal>
      </div>
    );//End return
  }//End render
  // componentDidMount() {
  //   if (this.props.data.technician_note && !this.props.showData) {
  //     this.props.form.setFieldsValue({ technician_note: this.props.data.technician_note });
  //   }//End if condition 
  // }//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(TechnicianRemarksModel));