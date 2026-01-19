@Entry
@Component
struct Index {
  build() {
    Column(){
      List(){
        ListItem(){
          Column(){
            //本地图片
            Image($r('app.media.img'))
              .width('80%').height('30%')
            //网络地址
            Image('https://aisearch.cdn.bcebos.com/homepage/dashboard/cardpanel/image/image_generate/4.png')
              .width('80%').height('30%')
            Text('Hello World 123')
              .fontSize(21)
            //按钮
            Button("提交")
              .width('40%').height(50)
            //输入框
            TextInput()
              .type(InputType.Password).width('80%')
          }
        }
      }
    }.width('100%')
  }
}