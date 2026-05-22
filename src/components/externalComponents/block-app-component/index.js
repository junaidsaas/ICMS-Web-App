import React, { Component } from 'react';
import './styles.less';

class BlockComponent extends Component {
	render() {
		const data = this.props;
		return (
			<div className="block-container">
				
				
				<img src={(data.image ? data.image : require('./bi.png'))} width="100px" alt=""/>
				<div className="p-l-20">
					<h2>Innotech Cloud</h2>
					<h1>{data.title ? data.title : 'Application Blocked!'}</h1>
					<p>{data.msg ? data.msg : 'Please contact to your app developer.'}</p>
				</div>
				
			</div>
		);//End return
	}//End render
}//End class

export default BlockComponent
