/*eslint-disable no-new-func*/
import React, { Component } from 'react';
import PHeader from '../../mutual/page-header';
import { Form, DatePicker, Select, Row, Col, Button, Spin, Tooltip } from 'antd';
import Services from '../../services';
// import renderHTML from 'react-render-html';
import DataTable from '../../externalComponents/andt-data-table-component';
import { connect } from 'react-redux';
import mapStateToProps from '../../../store/mapStateToProps';
import mapDispatchToState from '../../../store/action';
import $ from 'jquery';
import './styles.less';


const FormItem = Form.Item;
const Option = Select.Option;
const ButtonGroup = Button.Group;

class Reports extends Component {

    constructor(props) {
        super(props);
        this.content = {
            lable: "This is sample",
            desc: "This is desc",
        }
        this.state = {
            loader: false,
            colapseIcon: 'double-left',
            tableOverFlowIcon: 'arrows-alt',
            exportLoader: {
                pdf: false,
                excel: false
            },
            resCols: null,
            resVals: null,
            filterArr: [],
            data: null,
            hold_catagory_id: null,
            tablecontent: this.content,
            hold_value_for_export: null,
            hold_check_type: null,
            hold_check_list: null,
            tableOverFlow: false
        }
        this.dateFormat = 'DD-MM-YYYY';
    }//End constructor


    collapse = () => {
        $('.report-container').toggleClass('colhide');
        if (this.state.colapseIcon === 'double-left') {
            this.setState({ colapseIcon: 'double-right' });
        } else {
            this.setState({ colapseIcon: 'double-left' });
        }//End if condition
    }//End form
    tableOverFlowToggle = () => {
        this.setState({ tableOverFlow: !this.state.tableOverFlow });
        if (this.state.tableOverFlowIcon === 'arrows-alt') {
            this.setState({ tableOverFlowIcon: 'table' });
        } else {
            this.setState({ tableOverFlowIcon: 'arrows-alt' });
        }//End if condition
    }//End form

    submitForm = (e) => {
        e.preventDefault();
        this.props.form.validateFields((err, values) => {
            if (err) { return false; }
            this.setState({ loader: true, hold_value_for_export: values });
            Services.http('post', 'reports/index.php', values).then(res => {
                this.setState({ loader: false });
                if (res) {
                    if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }

                    for (var i = 0; i < res.cols.length; i++) {
                        //Convert string js function to real js function
                        res.cols[i].sorter = Function('"use strict";return (' + res.cols[i].sorter + ')')();
                    }//End for loop
                    this.setState({ resCols: res.cols, resVals: res.values, filterArr: res.customFilterArr, tablecontent: res.content });
                    console.log(res);
                } else {
                    this.setState({ resCols: null, resVals: null, filterArr: [], tablecontent: this.content });
                }//End if condition
            });
        });//End form properties
    }//End function

    exportData = (exportType) => {
        if (exportType === 'pdf') {
            this.setState({ exportLoader: { ...this.state.exportLoader, pdf: true } });
        } else {
            this.setState({ exportLoader: { ...this.state.exportLoader, excel: true } });
        }//End if condition
        var postVar = this.state.hold_value_for_export;
        postVar.requiredData = { ...this.props.store_values.brand, ...this.props.store_values.client };
        postVar.exportType = exportType;
        Services.http('post', 'reports/index.php', postVar).then(res => {
            this.setState({ exportLoader: false });
            this.setState({ exportLoader: { ...this.state.exportLoader, pdf: false, excel: false } });
            if (res) {
                if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
                Services.fileDownload(res.path, res.fileName);
                //console.log(res);
            }//End if condition
        });
    }//End function

    getCategoriesData = () => {
        this.setState({ loader: true });
        Services.http('get', 'sub-categories/get/index.php').then(res => {
            this.setState({ loader: false });
            if (res) {
                if (res.sessionError) { this.props.changeStateToReducer('showLoginScreen', true); return false }
                this.setState({ data: res.data });
            }//End if condition
        });
    }//End function

    category_list = (data) => {
        return data.map((item) => { return (<Option key={item.id} value={item.id}>{item.name}</Option>) });
    }//End function

    sub_category_list = (id) => {
        if (id === 'all') { return false; }
        let mainData = this.state.data;
        var sub_data = {}
        for (var i = 0; i < mainData.length; i++) {
            if (id.trim() === mainData[i]['id'].trim()) {
                sub_data = mainData[i]['sub_cat'];
                break;
            }//End if condition
        }//End for loop
        return sub_data.map((item) => { return (<Option key={item.id} value={item.id}>{item.name}</Option>) });
    }//End function


    render() {
        const { getFieldDecorator } = this.props.form;
        const st = this.state;

        return (
            <div className="report-container">
                <PHeader title="Reports" breadcrumb={[{ label: 'Reports' }]} />

                <Row gutter={20} className="rowColapse">
                    <Col lg={4} md={24} sm={24} xs={24} className="col1">
                        <Form className="form-container-2 form-style-2" onSubmit={this.submitForm}>

                            <FormItem label="Type:" hasFeedback>{getFieldDecorator('type', { initialValue: "", rules: [{ required: true, message: 'Please select type' }] })(
                                <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
                                    onChange={(e) => this.setState({ hold_check_type: e })}
                                >
                                    <Option value="">-Select-</Option>
                                    <Option value="status">Job Status</Option>
                                    <Option value="list">List</Option>
                                </Select>
                            )}</FormItem>

                            {(st.hold_check_type === 'status') &&
                                <FormItem label="Job Status:" hasFeedback>{getFieldDecorator('status', { initialValue: "all", rules: [{ required: true, message: 'Please select job status' }] })(
                                    <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}>
                                        <Option value="all">All</Option>
                                        <Option value="received">Received</Option>
                                        <Option value="work in progress">Work In Progress</Option>
                                        <Option value="completed">Completed</Option>
                                        <Option value="closed with bill">Closed - Billed</Option>
                                        <Option value="closed without bill">Closed - Unbilled</Option>
                                    </Select>
                                )}</FormItem>
                            }

                            {(st.hold_check_type === 'list') &&
                                <FormItem label="List Of:" hasFeedback>{getFieldDecorator('list', { initialValue: "", rules: [{ required: true, message: 'Please select status' }] })(
                                    <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}
                                        onChange={(e) => this.setState({ hold_check_list: e })}
                                    >
                                        <Option value="">-Select-</Option>
                                        <Option value="technician">Technician</Option>
                                        <Option value="items">Items</Option>
                                        <Option value="categories">Categories</Option>
                                    </Select>
                                )}</FormItem>
                            }

                            {(st.hold_check_type === 'list' && st.hold_check_list === 'technician') &&
                                <FormItem label="Status:" hasFeedback>{getFieldDecorator('technician_status', { initialValue: "all", rules: [{ required: true, message: 'Please select status' }] })(
                                    <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}>
                                        <Option value="all">All</Option>
                                        <Option value="active">Active</Option>
                                        <Option value="inactive">In Active</Option>
                                        <Option value="deleted">Deleted</Option>
                                    </Select>
                                )}</FormItem>
                            }

                            {(st.hold_check_type === 'list' && st.hold_check_list === 'items') &&
                                <FormItem label="Status:" hasFeedback>{getFieldDecorator('item_status', { initialValue: "all", rules: [{ required: true, message: 'Please select status' }] })(
                                    <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}>
                                        <Option value="all">All</Option>
                                        <Option value="active">Active</Option>
                                        <Option value="inactive">In Active</Option>
                                        <Option value="deleted">Deleted</Option>
                                    </Select>
                                )}</FormItem>
                            }

                            {(st.hold_check_type === 'list' && st.hold_check_list === 'items') &&
                                <span>
                                    <FormItem label="Category:" hasFeedback>{getFieldDecorator('category_ref_id', { initialValue: "all", rules: [{ required: true, message: 'Please select category' }] })(
                                        <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0} onChange={(e) => { this.setState({ hold_catagory_id: e }) }}>
                                            <Option value="all">All</Option>
                                            {st.data && this.category_list(st.data)}
                                        </Select>
                                    )}</FormItem>
                                    <FormItem label="Sub Category:" hasFeedback>{getFieldDecorator('sub_category_ref_id', { initialValue: "all", rules: [{ required: true, message: 'Please select sub category' }] })(
                                        <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}>
                                            <Option value="all">All</Option>
                                            {st.hold_catagory_id && this.sub_category_list(st.hold_catagory_id)}
                                        </Select>
                                    )}</FormItem>
                                </span>
                            }

                            {(st.hold_check_type === 'list' && st.hold_check_list === 'categories') &&
                                <FormItem label="Category: List" hasFeedback>{getFieldDecorator('category_ref_id', { initialValue: "all", rules: [{ required: true, message: 'Please select sub category' }] })(
                                    <Select showSearch optionFilterProp="children" filterOption={(input, option) => option.props.children.toLowerCase().indexOf(input.toLowerCase()) >= 0}>
                                        <Option value="all">All</Option>
                                        {st.data && this.category_list(st.data)}
                                    </Select>
                                )}</FormItem>
                            }

                            {(st.hold_check_type) &&
                                <span>
                                    <FormItem label="Date From:" hasFeedback>{getFieldDecorator('from_date', { rules: [{ required: false, message: 'Please select date' }], })(<DatePicker format={this.dateFormat} />)}</FormItem>
                                    <FormItem label="Date To:" hasFeedback>{getFieldDecorator('from_to', { rules: [{ required: false, message: 'Please select date' }], })(<DatePicker format={this.dateFormat} />)}</FormItem>
                                </span>
                            }

                            <Button className="w-full" htmlType="submit" type="primary" loading={st.loader}>Generate Report</Button>



                        </Form>
                    </Col>
                    <Col lg={20} md={24} sm={24} xs={24} className="col2 bg-side-line">

                        <Tooltip placement="top" title={"Collapse Form"}>
                            <Button shape="circle" icon={st.colapseIcon} onClick={() => this.collapse()} /> &nbsp;
                        </Tooltip>
                        <Tooltip placement="top" title={"Table Overflow"}>
                            <Button shape="circle" disabled={(st.resVals ? false : true)} icon={st.tableOverFlowIcon} onClick={() => this.tableOverFlowToggle()} />
                        </Tooltip>
                        <Spin spinning={st.loader} tip="Loading..." >
                            <DataTable
                                styleType={2}
                                label={st.tablecontent.lable}
                                desc={st.tablecontent.desc}
                                columns={(st.resCols ? st.resCols : [{ title: 'Geneate Report...', dataIndex: 'key' }])}
                                dataSource={(st.resVals ? st.resVals : [])}
                                overFlow={st.tableOverFlow}
                                showSizeChanger={true}
                                //filter="true"
                                pagination={{ itemDetails: true, showOnSinglePage: true }}
                                customFilter="true"
                                customFilterLabel="Filter by"
                                customFilterCol={st.filterArr}
                            />
                            <div className="exportBtnGroup">
                                Export: &nbsp;
                                <ButtonGroup>
                                    <Button loading={st.exportLoader.pdf} icon="file-pdf" onClick={() => this.exportData('pdf')}>PDF</Button>
                                    <Button loading={st.exportLoader.excel} icon="file-excel" onClick={() => this.exportData('excel')}>Excel</Button>
                                </ButtonGroup>
                            </div>
                        </Spin>
                    </Col>
                </Row>

            </div>
        )//End return
    }//End render
    componentDidMount() { this.getCategoriesData(); }//componentDidMount
}//End class

export default connect(mapStateToProps, mapDispatchToState)(Form.create()(Reports));