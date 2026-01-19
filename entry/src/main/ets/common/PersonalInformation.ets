export default class PersonalInformation{
  image?:string
  name?:string
  text?:string
  data?:string
  number?:number
  constructor(image:string,name:string,text:string,data:string,number: number) {
    this.image = image
    this.name = name
    this.text = text
    this.data = data
    this.number = number
  }
}