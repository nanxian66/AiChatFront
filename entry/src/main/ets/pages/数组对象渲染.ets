import Student from '../common/User';

@Entry
@Component

struct Index {

  stuArray:Student[]=[
    new Student("小明",16,"男"),
    new Student("小华",19,"女"),
    new Student("小巴",20,"男")
  ]

  @Builder
  builderStudent(student:Student){
    Row(){
      Text(`姓名：${student.stuName}`).fontColor(Color.Blue)
      Text(`年龄：${student.aeg}`)
      Text(`性别：${student.gender}`)
    }.width('100%').justifyContent(FlexAlign.SpaceBetween).height(70).padding(20)
  }

  build() {
    Column(){

      ForEach(this.stuArray,(index:Student)=>{
        this.builderStudent(index)
      })
    }

  }
}