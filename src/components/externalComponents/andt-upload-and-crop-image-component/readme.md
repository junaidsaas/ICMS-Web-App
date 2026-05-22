<UploadImage
    title="Upload a new image"
    inputFile={true}
    onChange={(imageFile) => this.setState({ profileImage: imageFile })}
    imageMaxSize={100000000}
    acceptedFileTypes='image/x-png, image/png, image/jpg, image/jpeg, image/gif'
    dimension={{ width: 222, height: 230 }}
    label="Upload Item Image"
    loadImage={{ path: "", image: "" }}
/>