import React, { Component } from 'react';
import './styles.css';
class ScreenLoader extends Component {
    render() {
			const { active, children } = this.props;
        return (
					<span className="c_k_screenLoader_0">
						
							<div className={active ? "container" : "container hide"}>
								<div className="content">

									<div className="_loading_overlay_spinner css-50etie">
										{/* <svg viewBox="25 25 50 50">
											<circle cx="50" cy="50" r="20" fill="none" strokeWidth="2" strokeMiterlimit="10"></circle>
										</svg> */}
										<img src={require('./762.svg')} width="80px" alt=""/>
									</div>

									<div className="label">
										{children ? children : <span>Loading,<br/> Please wait.....</span>}
									</div>
								</div>
							</div>

					</span>
        );
    }
}

export default ScreenLoader;