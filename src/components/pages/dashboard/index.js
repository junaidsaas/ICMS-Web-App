import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Row, Col, Spin } from 'antd';
import Services from '../../services';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import Widget from './partial/1-widget';
import Chart from './partial/2-chart';
import './styles.less';

class Dashboard extends Component {

  state = {
    loader: false,
    data: {
      chart_data: null,
      count_data: null
    },
    hideChart : false
  }

  getData = () => {
    this.setState({ loader: true });
    Services.http('get', 'dashboard/index.php').then(res => {
      this.setState({ loader: false });
      if (res) {
        if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }

        let data = this.state.data;
        data.chart_data = res.chart_data;
        data.count_data = res.count_data;
        this.setState({ data: data });

        //console.log(res);
      }//End if condition
    });
  }//End fcuntion

  resize() {
    this.setState({ hideChart: window.innerWidth <= 600 },() => {
      //alert(window.innerWidth+' - '+this.state.hideChart);
    });
  }

  render() {
    const st = this.state;
    return (
      <div className="dashboard-container">
        <PHeader title="Dashboard" breadcrumb={[{ label: 'Dashboard' }]} />

        <Spin size="large" spinning={this.state.loader} tip="Loading..." style={{ minHeight: '200px' }}>
          <Row gutter={20}>
            <Col lg={10} md={24} sm={24} xs={24}>
              {st.data.count_data && <Widget count_data={st.data.count_data} />}
            </Col>
            <Col lg={14} md={24} sm={24} xs={24}>
              {!st.hideChart && st.data.chart_data && <Chart chart_data={st.data.chart_data}/>}
            </Col>
          </Row>
        </Spin>
      </div>
    )//End return
  }//End render
  componentDidMount() {
    window.addEventListener("resize", this.resize.bind(this));
    this.resize();
    this.getData();
  }//End componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Dashboard);