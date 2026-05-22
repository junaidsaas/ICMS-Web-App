import React,{ Component } from 'react';
import { Row, Col } from 'antd';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import Services from '../../services';

class Footer extends Component{
  render(){
    const dfv = this.props.store_values.brand;
    return(
      <footer>
        <Row>
          <Col lg={14} md={14} sm={24} xs={24}> 
            <div className="m-t-8 center-1100">&copy; {Services.getCurrentYear()} <a href={dfv.productWebLink} target="_blank" rel="noopener noreferrer">{dfv.productName}</a>. All Rights Reserved.</div>
          </Col>
          <Col lg={10} md={10} sm={24} xs={24} className="text-right center-1100">
            Design and developed by &nbsp;
            <a href={dfv.brandWebLink} target="_blank" rel="noopener noreferrer">
              <img src={`${process.env.PUBLIC_URL}/image/${dfv.brandLogo}`} width="132px" alt=""/>
            </a>
          </Col>
        </Row>
      </footer>
    )//End return
  }//End render
}//end class

export default connect(mapStateToProps)(Footer);