import Message from '../common/Message'
import { Role } from '../common/Role'

@Entry
@Component

struct Index {

  @State SendButton:boolean = false

  doSendChange = (value:string) =>{
      this.SendButton = value ? true : false
  }

  messages:Message[]=[
    new Message(Role.user,"你好呀",'',"Color.White","#8CDDFA"),
    new Message(Role.AI,"你好呀,有什么能够帮助你的",'', "#000000","#ffffff"),
    new Message(Role.user,"你好呀",'',"Color.White","#8CDDFA"),
    new Message(Role.AI,"你好呀,有什么能够帮助你的",'',"#000000","#ffffff"),
    new Message(Role.user,"你好呀",'',"Color.White","#8CDDFA"),
    new Message(Role.AI,"你好呀,有什么能够帮助你的",'',"#000000","#ffffff"),
    new Message(Role.user,"你好呀",'',"Color.White","#8CDDFA"),
    new Message(Role.AI,"你好呀,有什么能够帮助你的",'',"#000000","#ffffff"),
    new Message(Role.user,"你好呀",'',"Color.White","#8CDDFA"),
    new Message(Role.AI,"你好呀,有什么能够帮助你的",'',"#000000","#ffffff"),
  ]

  @Builder
  builderMessage(message:Message){
    ListItem(){
      //用户聊天
      Row({space:10}){
        Image(
          message.role === Role.user ? $r("app.media.aitx") : $r("app.media.yhtx")
        ).width(40).borderRadius('50%')
        Column(){
          Text(message.role === Role.AI ? "南弦智能" : "南弦")
            .textAlign(message.role === Role.AI ? TextAlign.Start : TextAlign.End)
            .fontSize(15)
            .fontColor(Color.Grey)
            .width('100%')
            .margin({bottom:5})
          Text("无穷无穷无穷,hsjahfsdjfjdskjfsdkjfjsdkfjsk")
            .wordBreak(WordBreak.BREAK_ALL)
            .backgroundColor(message.bgColor)
            .borderRadius(20)
            .fontColor(message.fontColor)
            .padding(15)
        }
        .alignItems(HorizontalAlign.End)
        .padding(message.role===Role.AI ? {right:50}:{left:50})

      }
      .width('100%')
      .alignItems(VerticalAlign.Top)
      .direction(message.role ===Role.AI ? Direction.Ltr :  Direction.Rtl)
    } .padding({right:20,left:20})

  }




  build() {
    Column(){
      //上方头部
      Row(){
        Image($r("app.media.zjtp2")).width(30)
        Text("南弦智能AI客服机器人")
        Image($r("app.media.zjtp1")).width(30)
      }
      .padding({right:20,left:20})
      .justifyContent(FlexAlign.SpaceBetween)
      .width("100%")

      //聊天记录
      List({space:10}){
        ForEach(this.messages,(index:Message)=>{
          this.builderMessage(index)
        })

      }
      .backgroundColor('#fffaf4ea')
      .scrollBar(BarState.Off)
      .padding({top:10})
      .height(500)

      //提问框
      Column({space:10}){
        TextInput({placeholder:"给客服发送消息..."})
          .height(100)
          .onChange(this.doSendChange)
        Button("send/发送")
          .enabled(this.SendButton)
      }
      .padding({top:5,right:10,left:10})
      .backgroundColor(Color.White)
      .alignItems(HorizontalAlign.End)
      .width('100%')
    }
    .width("100%")

  }
}