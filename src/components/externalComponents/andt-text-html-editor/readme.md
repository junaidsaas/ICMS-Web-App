<HTMLEditor
    tabType="card"
    //defaultHTML="<p>This is demo</p>"
    //height="500px"
    get="text-editor || code-editor"
    label="Plain Text"
    tabNames={['Template Editor', 'HTML Editor']}
    onChange={(value) => this.setState({edValue : value})}
/>