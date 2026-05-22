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
                        <Col lg={12} md={12} sm={24} xs={24}>
                            <Avatar shape="square" size={262} src={data.db_image} style={{ width:'262px', height:'288px', backgroundColor: '#5db8fd', fontSize : '20px', border: '1px solid #e8e8e8' }}>No Image</Avatar>
                        </Col>
                        <Col lg={12} md={12} sm={24} xs={24}>
                            <p><b>Item Name:</b><br/>{data.name}</p>
                            <p><b>Category:</b><br/>{data.category}</p>
                            <p><b>Sub Category:</b><br/>{data.sub_category}</p>
                            <p><b>Inserted Date Time:</b><br/>{data.insert_date}, {data.insert_time}</p>
                            <p><b>Description:</b><br/>{data.description}</p>
                        </Col>
                    </Row>

                </Modal>
            </div>
        );
    }
}

export default ViewDetailsModal;