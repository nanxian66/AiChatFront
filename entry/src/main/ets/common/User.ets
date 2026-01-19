export default class Student{
  stuName ? : string
  aeg ? : number
  gender ? : string
  constructor(stuName:string , age:number , gender : string) {
    this.stuName = stuName
    this.aeg = age
    this.gender = gender
  }
  study = () =>{
    console.log(`${this.stuName}在学习,性别${this.gender}，今年${this.aeg}`)
  }
}