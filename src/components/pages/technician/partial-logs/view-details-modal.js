import React, { Component } from 'react';
import { Row, Col, Modal, Button, Avatar } from 'antd';
import '../styles.less'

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
                            <Avatar shape="square" size={264} src={data.db_image} style={{ width: '264px', height: '291px', backgroundColor: '#5db8fd', fontSize: '20px', border: '1px solid #e8e8e8' }}>No Image</Avatar>
                        </Col>
                        <Col lg={12} md={12} sm={24} xs={24}>

                            <p><b>Technician Name:</b><br />{data.name}</p>
                            <p><b>Contact No:</b><br />{data.contact_number}</p>
                            <p><b>Email Address:</b><br />{data.email}</p>
                            <p><b>Address:</b><br />{data.address}</p>
                            <p><b>Inserted Date Time:</b><br />{data.insert_date}, {data.insert_time}</p>
                        </Col>
                    </Row>
                    <hr className="hr m-t-15"/>
                    <Row gutter={20}>
                        <Col lg={12} md={12} sm={24} xs={24}>
                            <div>
                                <p className="m-b-5"><b>Related Documents:</b></p>
                                {(data.documents) ?
                                    data.documents.map((item, i) => {
                                        return (
                                            <div key={i}>
                                                <a className="tec_doc_link" rel="noopener noreferrer" target="_blank" href={item.link}>{item.docName}</a>
                                            </div>
                                        )//End return
                                    })
                                    : 'No documents found'
                                }
                            </div>
                        </Col>
                        <Col lg={12} md={12} sm={24} xs={24}>
                            <p><b>Description:</b><br />{data.description}</p>
                        </Col>
                    </Row>

                </Modal>
            </div>
        );
    }
}

export default ViewDetailsModal;