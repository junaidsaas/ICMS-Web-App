import styled from 'styled-components';

export default styled.div`
  margin-top: 20px;
  margin-bottom: 5px;
  position: relative;
  .ant-input{
    background:transparent;
    z-index: 1;
  }
  label {
    position: absolute !important;
    /*left: ${props => (props.isPrefix ? '30px' : '11px')};*/
    left: 0;
    line-height: 1.5;
    top: 4px;
    transition: 300ms ease all;
    color: rgba(0, 0, 0, 0.45);
    z-index: 0;
    .preIcon{
      position: initial;
      margin: 3px;
    }
  }
  .postIcon{
    left: 0;
    width: 100%;
    text-align: right;
    z-index: -1;
  }
  input {
    border-top: none;
    border-left: none;
    border-right: none;
    border-radius: 0;
    display: block;
    /* padding-left: ${props => (props.isPrefix ? '30px' : '11px')}; */
    padding-left : 0px;
    &:focus {
      outline: none;
      box-shadow: none !important;
    }
    &:focus,
    &:not([value='']),
    &:-webkit-autofill,
    &:-webkit-autofill:hover,
    &:-webkit-autofill:focus {
      & ~ label {
        top: -20px;
        left: 0px;
        font-size: 90%;
        color: ${props => (props.color || '#F06A2A')};
        .preIcon{
          font-size: 90%;
        }
      }
    }
  }
  i {
    position: absolute;
    top: 8px;
    left: 11px;
  }
  .prefix{
    color: #737373;
    font-size: 12px;
    margin-top: 10px;
    display: block;
    line-height: 10px;
  }
`;