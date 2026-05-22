import React from 'react';
import { Avatar } from 'antd';


export default {
    active: [
        {
            title: 'Sr',
            dataIndex: 'key',
            width: '5%',
            sorter: (a, b) => a.key - b.key,
        }, {
            title: 'Date',
            dataIndex: 'insert_date',
            width: '10%',
            sorter: (a, b) => a.insert_date.length - b.insert_date.length,
        }, {
            title: 'Job No.',
            dataIndex: 'complaint_number',
            width: '12%',
            sorter: (a, b) => a.complaint_number.length - b.complaint_number.length,
        }, {
            title: 'Customer Name',
            dataIndex: 'name',
            width: '17%',
            sorter: (a, b) => a.name.length - b.name.length,
        }, {
            title: 'Contact Number',
            dataIndex: 'contact_number',
            width: '12%',
            sorter: (a, b) => a.contact_number.length - b.contact_number.length,
        }, {
            title: 'Item',
            dataIndex: 'item',
            width: '17%',
            sorter: (a, b) => a.item.length - b.item.length,
            render: (text, row) =>
                <span className="flex-m">
                    <div><Avatar shape="square" size={24} src={row.item_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
                    <div className="p-l-10">{text}</div>
                </span>
        }, {
            title: 'Address',
            dataIndex: 'address',
            width: '23%',
            sorter: (a, b) => a.address.length - b.address.length,
        },
        {}
    ],

    work_in_progress: [
        {
            title: 'Sr',
            dataIndex: 'key',
            width: '5%',
            sorter: (a, b) => a.key - b.key,
        }, {
            title: 'Date',
            dataIndex: 'insert_date',
            width: '10%',
            sorter: (a, b) => a.insert_date.length - b.insert_date.length,
        }, {
            title: 'Job No.',
            dataIndex: 'complaint_number',
            width: '12%',
            sorter: (a, b) => a.complaint_number.length - b.complaint_number.length,
        }, {
            title: 'Customer Name',
            dataIndex: 'name',
            width: '17%',
            sorter: (a, b) => a.name.length - b.name.length,
        }, {
            title: 'Contact Number',
            dataIndex: 'contact_number',
            width: '12%',
            sorter: (a, b) => a.contact_number.length - b.contact_number.length,
        }, {
            title: 'Technician Name',
            dataIndex: 'technician',
            width: '17%',
            sorter: (a, b) => a.technician.length - b.technician.length
        }, {
            title: 'Address',
            dataIndex: 'address',
            width: '23%',
            sorter: (a, b) => a.address.length - b.address.length,
        },
        {}
    ],

    completed: [
        {
            title: 'Sr',
            dataIndex: 'key',
            width: '5%',
            sorter: (a, b) => a.key - b.key,
        }, {
            title: 'Date',
            dataIndex: 'insert_date',
            width: '8%',
            sorter: (a, b) => a.insert_date.length - b.insert_date.length,
        }, {
            title: 'Job No.',
            dataIndex: 'complaint_number',
            width: '11%',
            sorter: (a, b) => a.complaint_number.length - b.complaint_number.length,
        }, {
            title: 'Customer Name',
            dataIndex: 'name',
            width: '14%',
            sorter: (a, b) => a.name.length - b.name.length,
        }, {
            title: 'Contact Number',
            dataIndex: 'contact_number',
            width: '11%',
            sorter: (a, b) => a.contact_number.length - b.contact_number.length,
        }, {
            title: 'Technician Name',
            dataIndex: 'technician',
            width: '16%',
            sorter: (a, b) => a.technician.length - b.technician.length,
            // render: (text, row) =>
            //     <span className="flex-m">
            //         <div><Avatar shape="square" size={24} src={row.technician_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
            //         <div className="p-l-10">{text}</div>
            //     </span>
        }, {
            title: 'Address',
            dataIndex: 'address',
            width: '20%',
            sorter: (a, b) => a.address.length - b.address.length,
        }, {
            title: 'Bill Document',
            dataIndex: 'bill_document',
            width: '11%',
            render: (billDoc, row) =>
                <span className="flex-m">
                    {billDoc ?
                        <span><i style={{ color: '#11c711' }} className="fs-14 m-r-8 fa fa-check-circle" aria-hidden="true"></i><a href={billDoc} rel="noopener noreferrer" target="_blank">View Document</a></span>
                        :
                        <span><i style={{ color: '#ff8100' }} className="fs-14 m-r-8 fa fa-exclamation-triangle" aria-hidden="true"></i>Not uploaded</span>
                    }
                </span>
        },
        {}
    ],

    closed_with_bill: [
        {
            title: 'Sr',
            dataIndex: 'key',
            width: '5%',
            sorter: (a, b) => a.key - b.key,
        }, {
            title: 'Date',
            dataIndex: 'insert_date',
            width: '8%',
            sorter: (a, b) => a.insert_date.length - b.insert_date.length,
        }, {
            title: 'Job No.',
            dataIndex: 'complaint_number',
            width: '11%',
            sorter: (a, b) => a.complaint_number.length - b.complaint_number.length,
        }, {
            title: 'Customer Name',
            dataIndex: 'name',
            width: '13%',
            sorter: (a, b) => a.name.length - b.name.length,
        }, {
            title: 'Contact Number',
            dataIndex: 'contact_number',
            width: '12%',
            sorter: (a, b) => a.contact_number.length - b.contact_number.length,
        }, {
            title: 'Technician Name',
            dataIndex: 'technician',
            width: '15%',
            sorter: (a, b) => a.technician.length - b.technician.length,
            // render: (text, row) =>
            //     <span className="flex-m">
            //         <div><Avatar shape="square" size={24} src={row.technician_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
            //         <div className="p-l-10">{text}</div>
            //     </span>
        }, {
            title: 'Address',
            dataIndex: 'address',
            width: '20%',
            sorter: (a, b) => a.address.length - b.address.length,
        }, {
            title: 'Bill Document',
            dataIndex: 'bill_document',
            width: '11%',
            render: (billDoc, row) =>
                <span className="flex-m">
                    {billDoc ?
                        <span><i style={{ color: '#11c711' }} className="fs-14 m-r-8 fa fa-check-circle" aria-hidden="true"></i><a href={billDoc} rel="noopener noreferrer" target="_blank">View Document</a></span>
                        :
                        <span><i style={{ color: '#ff8100' }} className="fs-14 m-r-8 fa fa-exclamation-triangle" aria-hidden="true"></i>Not uploaded</span>
                    }
                </span>
        },
        {}
    ],
    closed_without_bill: [
        {
            title: 'Sr',
            dataIndex: 'key',
            width: '5%',
            sorter: (a, b) => a.key - b.key,
        }, {
            title: 'Date',
            dataIndex: 'insert_date',
            width: '8%',
            sorter: (a, b) => a.insert_date.length - b.insert_date.length,
        }, {
            title: 'Job No.',
            dataIndex: 'complaint_number',
            width: '11%',
            sorter: (a, b) => a.complaint_number.length - b.complaint_number.length,
        }, {
            title: 'Customer Name',
            dataIndex: 'name',
            width: '18%',
            sorter: (a, b) => a.name.length - b.name.length,
        }, {
            title: 'Contact Number',
            dataIndex: 'contact_number',
            width: '12%',
            sorter: (a, b) => a.contact_number.length - b.contact_number.length,
        }, {
            title: 'Technician Name',
            dataIndex: 'technician',
            width: '16%',
            sorter: (a, b) => a.technician.length - b.technician.length,
            // render: (text, row) =>
            //     <span className="flex-m">
            //         <div><Avatar shape="square" size={24} src={row.technician_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
            //         <div className="p-l-10">{text}</div>
            //     </span>
        }, {
            title: 'Address',
            dataIndex: 'address',
            width: '26%',
            sorter: (a, b) => a.address.length - b.address.length,
        },
        {}
    ],
    trash: [
        {
            title: 'Sr',
            dataIndex: 'key',
            width: '5%',
            sorter: (a, b) => a.key - b.key,
        }, {
            title: 'Date',
            dataIndex: 'insert_date',
            width: '10%',
            sorter: (a, b) => a.insert_date.length - b.insert_date.length,
        }, {
            title: 'Job No.',
            dataIndex: 'complaint_number',
            width: '12%',
            sorter: (a, b) => a.complaint_number.length - b.complaint_number.length,
        }, {
            title: 'Customer Name',
            dataIndex: 'name',
            width: '17%',
            sorter: (a, b) => a.name.length - b.name.length,
        }, {
            title: 'Contact Number',
            dataIndex: 'contact_number',
            width: '12%',
            sorter: (a, b) => a.contact_number.length - b.contact_number.length,
        }, {
            title: 'Item',
            dataIndex: 'item',
            width: '19%',
            sorter: (a, b) => a.item.length - b.item.length,
            render: (text, row) =>
                <span className="flex-m">
                    <div><Avatar shape="square" size={24} src={row.item_img} style={{ backgroundColor: '#5db8fd', fontSize: '12px' }}><i className="fa fa-exclamation-triangle" /></Avatar></div>
                    <div className="p-l-10">{text}</div>
                </span>
        }, {
            title: 'Address',
            dataIndex: 'address',
            width: '21%',
            sorter: (a, b) => a.address.length - b.address.length,
        },
        {}
    ]


}