import React, { Component } from 'react';
import { Row, Col, Modal, Button, Avatar } from 'antd';

class ViewDetailsModal extends Component {
    render() {
        const data = this.props.data;
        //console.log(data);
        return (
            <div>
                <Modal
                    width={600}
                    centered
                    maskClosable={false}
                    title={"View Details"}
                    visible={this.props.show}
                    onCancel={() => this.props.onClose()}
                    footer={[<Button key="submit" onClick={() => this.props.onClose()}>Close</Button>]}
                >

                    <Row gutter={20}>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Job Date:</b><br/>{data.insert_date}</p>
                        </Col>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Job No:</b><br/>{data.complaint_number}</p>
                        </Col>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Customer Name:</b><br/>{data.name}</p>
                        </Col>
                    </Row>
                    <Row gutter={20}>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Contact Number:</b><br/>{data.contact_number}</p>
                        </Col>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Email:</b><br/>{data.email}</p>
                        </Col>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>City:</b><br/>{data.city}</p>
                        </Col>
                    </Row>
                    <Row gutter={20}>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Date of Purchase:</b><br/>{data.purchase_date}</p>
                        </Col>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Item:</b><br/>{data.item}</p>
                        </Col>
                        <Col lg={8} md={8} sm={24} xs={24}>
                            <p><b>Address:</b><br/>{data.address}</p>
                        </Col>
                    </Row>
                    <p><b>Description:</b><br/>{data.description}</p>

                    {data.technician && <hr className="hr m-b-20"/>}

                    <Row>
                        <Col lg={12} md={12} sm={24} xs={24}>
                            {data.technician && 
                                <span>
                                    <b className="dis-block m-b-5">Technician:</b>
                                    <p><Avatar shape="square" size={24} src={data.technician_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle"/></Avatar> &nbsp;{data.technician}</p>
                                    <p><b>Technician Assign Date:</b><br/>{data.assign_date}, {data.assign_time}</p>
                                </span>
                            }
                            {data.bill_amount && <p><b>Bill Amount:</b><br/>{data.bill_amount}</p>}
                            {data.payment_desc && <p><b>Payment Remarks:</b><br/>{data.payment_desc}</p>}
                        </Col>
                        <Col lg={12} md={12} sm={24} xs={24}>
                            {data.completed_status_desc && <p><b>Task Completed Descriptin:</b><br/>{data.completed_status_desc}</p>}
                            {data.bill_document && <p><b>Bill Document:</b><br/><i style={{color:'#338bbb'}} className="fs-14 m-r-8 fa fa-file-o" aria-hidden="true"></i><a href={data.bill_document} rel="noopener noreferrer" target="_blank">View Document</a></p>}
                            
                        </Col>
                    </Row>



                    
                                            
                    
                </Modal>
            </div>
        );
    }
}

export default ViewDetailsModal;