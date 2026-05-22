import React, { Component } from 'react';
import { Tabs } from 'antd';
import { Editor } from '@tinymce/tinymce-react';

//CodeMirror editor -----------------------//
import {Controlled as CodeMirror} from 'react-codemirror2'
import 'codemirror/mode/htmlembedded/htmlembedded';
import 'codemirror/mode/javascript/javascript';
import 'codemirror/keymap/sublime';
//import 'codemirror/keymap/emacs';
//import 'codemirror/keymap/vim';
//-----------------------------------------//

import "./css/styles.css";

const TabPane = Tabs.TabPane;

class HTMLEditor extends Component {

	state = {
		apiKey: 'zvk0g5o1ku41uigk1i66of6md5s0x4x6jpm32tpfsnobfkgp',
		editorPlugins: 'print preview fullpage searchreplace autolink directionality visualblocks visualchars fullscreen image link media template codesample table charmap hr pagebreak nonbreaking anchor toc insertdatetime advlist lists wordcount imagetools textpattern help',
		editorToolbar: 'formatselect | bold italic strikethrough forecolor backcolor permanentpen formatpainter | link image media pageembed | alignleft aligncenter alignright alignjustify  | numlist bullist outdent indent | removeformat | addcomment',
		htmlCode: '',
		transferCode: '',
		htmlHold : this.props.defaultHTML
	}

	codeMirrorOptions = {
		mode: 'htmlembedded',
		keyMap: 'sublime',
		//mode: 'javascript',
		//mode: 'string',
		//theme: 'darcula',
		lineNumbers: true
	}

	_handleOnChange = (value) => {this.setState({ htmlCode:  value}, () => {this.props.onChange(value);})}//End function
	_handleOnTabChange = (key) => {if(key === '1'){this.setState({transferCode : this.state.htmlCode});}}//End function


	render() {
		return (
			<div className="c_k_editor_0">

				{this.props.get === 'text-editor' && 
						<div className="singleContainer">
							{this.props.label && <div className="singleCideEditorTitle">{this.props.label}</div>}
							<Editor
								apiKey={this.state.apiKey}
								//initialValue=""
								init={{height : this.props.height ? this.props.height : '480px',plugins: this.state.editorPlugins,toolbar: this.state.editorToolbar,}}
								value={this.state.transferCode}
								onChange={(e) => this._handleOnChange(e.target.getContent())}
							/>
						</div>					
				}
				{this.props.get === 'code-editor' && 
						<div className="singleContainer">
							{this.props.label && <div className="singleCideEditorTitle">{this.props.label}</div>}

							<div style={{'height' : this.props.height ? this.props.height : '480px',  'border':'1px solid #e8e8e8'}}>
								<CodeMirror
										className="htmlCodeEditor"
										value={this.state.htmlCode}
										options={this.codeMirrorOptions}
										onBeforeChange={(e,d,v) => {this._handleOnChange(v)}}
										//onChange={(editor, data, value) => {this._handleOnChange(value)}}
									/> 
							</div>
						</div>				
				}

				{!this.props.get && 
					<Tabs defaultActiveKey="1" onChange={this._handleOnTabChange} type={this.props.tabType}>
						<TabPane tab={this.props.tabNames ? this.props.tabNames[0] : 'Text Editor'} key="1">

							<div className="container">
								<div className="subContainer">
									<Editor
										apiKey={this.state.apiKey}
										//initialValue=""
										init={{height : this.props.height ? this.props.height : '480px',plugins: this.state.editorPlugins,toolbar: this.state.editorToolbar,}}
										value={this.state.transferCode}
										onChange={(e) => this._handleOnChange(e.target.getContent())}
									/>
								</div>
							</div>

						</TabPane>
						<TabPane tab={this.props.tabNames ? (this.props.tabNames[1] ? this.props.tabNames[1] : 'Code Editor') : 'Code Editor'} key="2">
							
							<div className="container">
								<div className="subContainer" style={{'padding':'0px'}}>

									<div style={{'height' : this.props.height ? this.props.height : '480px'}}>
										<CodeMirror
											className="htmlCodeEditor"
											value={this.state.htmlCode}
											options={this.codeMirrorOptions}
											onBeforeChange={(e,d,v) => {this._handleOnChange(v)}}
											//onChange={(editor, data, value) => {/*this._handleOnChange(value)*/}}
										/>
									</div>

								</div>
							</div>

						</TabPane>
					</Tabs>
				}
			</div>
		);//End return
	}//End render


	componentWillReceiveProps(nextProps,state){
		//Update state after dataSource of table (update table after add and delete record)
		if(this.state.htmlHold !== nextProps.defaultHTML){
			this.setState({
				htmlHold : nextProps.defaultHTML,
				htmlCode : nextProps.defaultHTML,
				transferCode : nextProps.defaultHTML
			});
		}//End if condition
	}//End componentWillReceiveProps



}//End class



export default HTMLEditor;