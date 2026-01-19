@Entry
@Component
struct Index {

@Builder qt(textValue:string){
  Text(textValue)
    .fontColor('#017DFF')
}

  build() {
    Column(){
      //上方部分
      Column({space:25}){
        //图片
        Image('https://id1.cloud.huawei.com/CAS/static_rss/blue/rss_20251023/CAS/vue3/vuebuild/img/ic_header_logo.png')
          .width('15%')

        //文字
        Column({space:6}){
          Text('华为账号').fontSize(30).fontWeight(700)
          Text('登录账号以使用云空间、应用市场及更多服务').fontColor('#667086')
        }

        //国家
        Row(){
          Text('国家/地区').fontSize(20)
          Row(){
            Text('中国 +86').fontSize(17).fontColor('#667086')
            Image($r('app.media.img')).width('4%')
          }
        }.margin({top:30})
        .width('90%')
        .justifyContent(FlexAlign.SpaceBetween)

        //输入框
        Column(){
          //手机号
          Row(){
            TextInput({placeholder:'手机号'})
              .padding(0)
              .fontSize(20)
              .placeholderFont({size:20})
              .placeholderColor('#667086')
              .backgroundColor(Color.Transparent)
          }
          .width('100%')
          .height(60)
          .border({width:{bottom:1},style:BorderStyle.Solid,color:'#E7E7E7'})
          //短信登录
          Row(){
            TextInput({placeholder:'短信验证码'})
              .fontSize(20)
              .padding(0)
              .placeholderFont({size:22})
              .placeholderColor('#667086')
              .backgroundColor(Color.Transparent)
              .layoutWeight(5)
            Text('获取验证码').fontColor('#ff3a9de7')
              .layoutWeight(3)
              .fontSize(20)
              .textAlign(TextAlign.End)
          }

          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')
          .height(70)
          .border({width:{bottom:1},style:BorderStyle.Solid,color:'#E7E7E7'})
        }.width('90%')//.margin({top:10})

        //登录注册和密码登录
        Column({space:20}){

          Button("登录/注册")
            .width('90%')
            .height(40)
            .borderRadius(50)
            .margin({top:10})
            .backgroundColor('#99CBFF')
            .fontSize(20)
            .enabled(false)//禁用，无法点击
          Text('密码登录').fontColor('#017DFF')
        }

      }.height('70%')


      //下方部分
      Column(){

        //其他登录
        Column({space:15}){
          Text('其他方式登陆').fontColor('#667086')
          Image('https://id1.cloud.huawei.com/CAS/static_rss/blue/rss_20251023/CAS/vue3/vuebuild/img/wap_qq_huawei.png')
            .width('45%')
        }.width('30%')
        //其他
        Row(){

          this.qt("遇到问题")
          Line({width:1,height:20}).backgroundColor('#667086')
          this.qt("用户协议")
          Line({width:1,height:20}).backgroundColor('#667086')
          this.qt("隐私声明")
        }
        .margin({top:20})
        .justifyContent(FlexAlign.SpaceBetween)
        .width('80%')
      }
      .justifyContent(FlexAlign.End)
      .height("30%")
    }
    .height('100%')
    .width('100%')
  }
}