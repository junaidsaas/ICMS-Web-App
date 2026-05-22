import React, { Component } from 'react';
import Highcharts from 'highcharts';
import HighchartsReact from 'highcharts-react-official';

class Chart extends Component {
    state = {
        graphOptions : {
            chart: { height: 450 },
            title: { text: '',align:'left'},
            subtitle: {text: '',align:'left'},
            tooltip: { shared: true, crosshairs: {width:2} }, 
            yAxis: { title: { text: '' }, opposite: false },
            xAxis: {
                gridLineWidth: 1,
                //plotBands: [{color: '#FCFFC5',from: 2,to: 10}],
                categories: [],
                tickInterval: 5,
                tickPixelInterval : 30,
                labels: {
                    tickPosition : 'inside',
                    autoRotation : true,
                    //style: {fontSize:'15px'}
                }
            },
            legend: {
                layout: 'horizontal',
                align: 'right',
                verticalAlign: 'top'
            },
            plotOptions: {
                series: {
                    label: {connectorAllowed: true},
                    //pointStart: '16 Mar, 5pm',
                    showInLegend : true,
                },
                marker: {
                    lineWidth: 100
                }
            },
            series: [{},{},{},{},{}],
            responsive: {
                rules: [{
                    condition: {maxWidth: 500},
                    chartOptions: {
                        legend: {
                            layout: 'horizontal',
                            align: 'center',
                            verticalAlign: 'bottom'
                        }
                    }
                }]
            }
        }
    }

    render() {
        return (
            <div>
                <HighchartsReact highcharts={Highcharts} options={this.state.graphOptions} />            
            </div>
        );//End return
    }//End render
    componentWillMount(){
        let propsChart = this.props.chart_data;
        let chartStData = this.state.graphOptions;

        chartStData.xAxis.categories = propsChart.xAxis;
        chartStData.xAxis.tickPixelInterval = propsChart.xAxis.length;

        chartStData.title.text = propsChart.title;
        chartStData.subtitle.text = propsChart.subtitle;


        chartStData.series[0].name = propsChart.series[0].name;
        chartStData.series[0].data = propsChart.series[0].data;
        chartStData.series[0].color = propsChart.series[0].color;
        chartStData.series[0].lineWidth = propsChart.series[0].lineWidth;

        chartStData.series[1].name = propsChart.series[1].name;
        chartStData.series[1].data = propsChart.series[1].data;
        chartStData.series[1].color = propsChart.series[1].color;
        chartStData.series[1].lineWidth = propsChart.series[1].lineWidth;

        chartStData.series[2].name = propsChart.series[2].name;
        chartStData.series[2].data = propsChart.series[2].data;
        chartStData.series[2].color = propsChart.series[2].color;
        chartStData.series[2].lineWidth = propsChart.series[2].lineWidth;

        chartStData.series[3].name = propsChart.series[3].name;
        chartStData.series[3].data = propsChart.series[3].data;
        chartStData.series[3].color = propsChart.series[3].color;
        chartStData.series[3].lineWidth = propsChart.series[3].lineWidth;

        chartStData.series[4].name = propsChart.series[4].name;
        chartStData.series[4].data = propsChart.series[4].data;
        chartStData.series[4].color = propsChart.series[4].color;
        chartStData.series[4].lineWidth = propsChart.series[4].lineWidth;


        this.setState({graphOptions : chartStData});
    }//End componentWillMount
}//End class

export default Chart;