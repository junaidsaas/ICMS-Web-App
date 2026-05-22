/*eslint-disable no-useless-escape*/
/*eslint-disable no-unreachable*/
import axios from 'axios';
import { notification } from 'antd';

const Services = {
  http : (method,url,data,raffData) => {
    //console.log(url);
    url = window.domainPath+'/apis/'+url;
    return axios({method,url,data,
      //Send browser cookies created by php session (withCredentials: true)
      //If you remove this then php session will not be pass to another php page
      withCredentials: true,
    }).then(res => {
      res = res.data;
      //Show raff data in console
      if(raffData){console.log(res);}

      if(res.status){
        res.sessionError = false
        return res;
      }else{
        if(res.sessionError){
          notification['error']({
            message: 'Session Expired',
            description: res.error,
            duration: 5,
          });
          return res;
        }else{
          console.log(res);
          notification['error']({
            message: 'Error: Invalid data',
            description: res.error,
            duration: 5,
          });
        }//End if conition

      }//End if condition
    }).catch(error => {
      console.log(error);
      notification['error']({
        message: 'Error: Could not connect to Host',
        description: 'Please check your internet connection and try again',
        duration: 10,
        style: {width: 450, marginLeft: 335 - 400},
      });
    });

  },//End function

  encode64 : (input) => {
    input = escape(input);
    var keyStr = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=";
    var output = "";
    var chr1, chr2, chr3 = "";
    var enc1, enc2, enc3, enc4 = "";
    var i = 0;
    do {
      chr1 = input.charCodeAt(i++);
      chr2 = input.charCodeAt(i++);
      chr3 = input.charCodeAt(i++);
      enc1 = chr1 >> 2;
      enc2 = ((chr1 & 3) << 4) | (chr2 >> 4);
      enc3 = ((chr2 & 15) << 2) | (chr3 >> 6);
      enc4 = chr3 & 63;
      if (isNaN(chr2)) {
        enc3 = enc4 = 64;
      } else if (isNaN(chr3)) {
        enc4 = 64;
      }
      output = output + keyStr.charAt(enc1)+keyStr.charAt(enc2)+keyStr.charAt(enc3)+keyStr.charAt(enc4);
      chr1 = chr2 = chr3 = "";
      enc1 = enc2 = enc3 = enc4 = "";
    } while (i < input.length);
    return output;
  },//End function

  decode64 : (input) => {
    if(!input){return false;}
    var keyStr = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=";
    var output = "";
    var chr1, chr2, chr3 = "";
    var enc1, enc2, enc3, enc4 = "";
    var i = 0;
    // remove all characters that are not A-Z, a-z, 0-9, +, /, or =
    var base64test = /[^A-Za-z0-9\+\/\=]/g;
    if (base64test.exec(input)) {
      alert("There were invalid base64 characters in the input text.\n" +
        "Valid base64 characters are A-Z, a-z, 0-9, '+', '/',and '='\n" +
        "Expect errors in decoding.");
    }
    input = input.replace(/[^A-Za-z0-9\+\/\=]/g, "");
    do {
      enc1 = keyStr.indexOf(input.charAt(i++));
      enc2 = keyStr.indexOf(input.charAt(i++));
      enc3 = keyStr.indexOf(input.charAt(i++));
      enc4 = keyStr.indexOf(input.charAt(i++));
      chr1 = (enc1 << 2) | (enc2 >> 4);
      chr2 = ((enc2 & 15) << 4) | (enc3 >> 2);
      chr3 = ((enc3 & 3) << 6) | enc4;
      output = output + String.fromCharCode(chr1);
      if (enc3 !== 64) {
        output = output + String.fromCharCode(chr2);
      }
      if (enc4 !== 64) {
        output = output + String.fromCharCode(chr3);
      }
      chr1 = chr2 = chr3 = "";
      enc1 = enc2 = enc3 = enc4 = "";
    } while (i < input.length);
    return unescape(output);
  },//End function

  fileDownload : (path,fileName) => {
    var element = document.createElement('a');
    element.setAttribute('href', path);
    element.setAttribute('target', '_blank');
    element.setAttribute('download', fileName);
    element.style.display = 'none';
    document.body.appendChild(element);
    //console.log(element);
    element.click();
    document.body.removeChild(element);
  },//End function

  getCurrentYear : () => {
    const dt = new Date();
    return dt.getFullYear();
  },//End function
  
  setUserData : (localStorageName,userData) => {
    localStorage.setItem(localStorageName, Services.encode64(JSON.stringify(userData)));
  },//End function

  getUserData : (localStorageName) => {
    return JSON.parse(Services.decode64(localStorage.getItem(localStorageName)))
  },//End function

  post_obj : (values,uploadable_file,colName) => {
    const postObj = new FormData();
    if(uploadable_file){postObj.append(colName, uploadable_file, uploadable_file.name);}//End if condition//Adding file if available
    Object.keys(values).forEach(function(key){postObj.append(key, values[key]);});//Appending values in postObj
    return postObj;
  },//End function
  

}//End Services

export default Services;
