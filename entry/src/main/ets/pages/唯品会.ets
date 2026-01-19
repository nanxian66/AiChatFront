@Entry
@Component

struct Index {

  username ? : string
  password ? : string

  @State LoginEnabled :boolean = false;
  @State LoginBgColor :Color | string = '#CACCD2'

  doTextChange = (value:string)=>{
    this.username = value
    this.LoginEnabled = this.username && this.password ? true : false
    this.LoginBgColor = this.LoginEnabled ?  '#DD3D95' :'#CACCD2'
  }
  doPasswordChange = (value:string)=>{
    this.password = value
    this.LoginEnabled = this.username && this.password ? true : false
    this.LoginBgColor = this.LoginEnabled ? '#DD3D95' :'#CACCD2'
  }

  @Builder MyInput(textValue:string,placeholderValue:string,inputType:InputType){
    Row(){
      Text(textValue).width(60).fontSize(20)
      TextInput({placeholder:placeholderValue})
        .type(inputType)
        .fontSize(20)
        .placeholderFont({size:20})
        .placeholderColor('#D2DCDC')
        .backgroundColor(Color.Transparent)
        .layoutWeight(1)//等分宽度1
        .onChange(inputType === InputType.Password ? this.doPasswordChange : this.doTextChange)
    }
    .InputStyle()
  }

  @Styles InputStyle(){
    .height(70)
    .border({width:{bottom:1},style:BorderStyle.Solid,color:'#E7E7E7'})
    .padding({left:20,right:20})
  }

  build() {
    Column(){

      //头部图片
      Row(){
        Image('https://mlogin.vip.com/asserts/img/logo.ac5608f4.png')
          .width('40%')
      }
      .height(200)
      .backgroundImage('https://mlogin.vip.com/asserts/img/login_bg.3a93a8bf.jpg')
      .backgroundImageSize(ImageSize.Cover)
      .width('100%')
      .justifyContent(FlexAlign.Center)

      //登录框
      this.MyInput("登录名","请输入手机号或邮箱",InputType.Normal)

      //密码框
      this.MyInput("密码","请输入密码",InputType.Password)

      //登录按钮
      Button("登录")
        .width('90%')
        .height(50)
        .borderRadius(50)
        .margin({top:35})
        .backgroundColor(this.LoginBgColor)
        .fontSize(20)
        .enabled(this.LoginEnabled)//禁用，无法点击



      //隐私条款
      Row(){
        Checkbox().selectedColor('#79D072')  // 唯品会粉色
          .shape(CheckBoxShape.ROUNDED_SQUARE)
        Text(){
          Span("我已阅读并同意").fontColor('#D2DCDC').fontSize(15)
          Span("《唯品会服务条款》").fontColor('#2C8BFA').fontSize(15)
            .decoration({
              type:TextDecorationType.Underline,
              color:'#2C8BFA'
            })
          Span("、").fontColor('#D2DCDC').fontSize(15)
          Span("《唯品会隐私政策》").fontColor('#2C8BFA').fontSize(15)
            .decoration({
              type:TextDecorationType.Underline,
              color:'#2C8BFA'
            })
        }.layoutWeight(1)
      }.width('80%').margin({top:15})
      //忘记密码
      //手机号注册登录




    }
    .width('100%')
  }
}