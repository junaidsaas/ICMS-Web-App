import React, { Component } from 'react';
import { Input, Icon } from 'antd';
import MaterialInputWrapper from './styles';

class MaterialInput extends Component {
	render() {
		const { placeholder, prefix, preIcon, postIcon,  color, ...params } = this.props;
		return (
			<div>
				<MaterialInputWrapper isPrefix={!!prefix} color={color}>
					<Input {...params}/>
					<span className="prefix">{prefix}</span>
					<label>
						{preIcon && <Icon className="preIcon" type={preIcon} />}
						{placeholder}
					</label>
					{postIcon && <Icon className="postIcon" type={postIcon}/>}
				</MaterialInputWrapper>
			</div>
		);
	}
}

export default MaterialInput;