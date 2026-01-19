import { Role } from "./Role";

export default class Message{
  role?:Role
  text?:string
  name?:string
  fontColor?:string
  bgColor?:string

  constructor(role:Role,text:string,name:string,fontColor?:string,bgColor?:string) {
    this.role = role
    this.text = text
    this.name = name
    this.fontColor = fontColor
    this.bgColor = bgColor
  }
}