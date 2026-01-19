import PersonalInformation from '../common/PersonalInformation'

@Entry
@Component

struct Index {

  personalInformation:PersonalInformation[]=[
    new PersonalInformation('tx1', '小明',  '说到时候看🤯', '1-3 23:28 来自内蒙古',21),
    new PersonalInformation('tx7', '东方',  '和大航海时代很多事都会很多的金沙酒店和时间到那时基督教世界的哈苏丹红事件', '1-9 20:05 来自成都',91),
    new PersonalInformation('yhtx', '陈志明',  '我是小狗', '1-2 21:28 来自江西',99),
    new PersonalInformation('tx2', '北风',  '发撒不方便呢', '1-4 15:45 来自北京',31),
    new PersonalInformation('tx3', '小花',  '哦吃撒查收年初开始', '1-5 09:12 来自上海',32),
    new PersonalInformation('tx4', '西楼',  '撒层面上擦肩删除', '1-6 18:30 来自广州',23),
    new PersonalInformation('tx5', '老刘',  '成为迄今开门去昆明', '1-7 11:22 来自深圳',67),
    new PersonalInformation('tx6', '北辰',  '是啊借记卡卡牌', '1-8 14:15 来自杭州',28),
  ]

  @Builder
  BuilderComment(Index:PersonalInformation){

    ListItem(){

      Row({space:10}){
        Image($r(`app.media.${Index.image}`)).width(40).borderRadius('50%').margin({top:15})
        Column(){
          Text(Index.name).fontSize(17).fontColor('#555358')
            .padding({bottom:10})
            .width('100%')
          Text(Index.text).fontSize(20)
            .padding({bottom:10})
            .width('100%')
          Row(){
            Text(Index.data).fontColor('#9C9EA0').fontSize(14)
            Row({space:15}){
              Row(){
                Image($r('app.media.img_dz')).width(20)
                Text(`${Index.number}`).fontColor('#9C9EA0').fontSize(14)
              }
              Image($r('app.media.img_pl')).width(20)

            }
          }
          .justifyContent(FlexAlign.SpaceBetween)
          .width('100%')

        }
        .borderWidth({ bottom: 1 })
        .borderColor('#ffe5e3e3')
        .padding({right:50,top:15,bottom:15})
        .justifyContent(FlexAlign.SpaceBetween)
        .width('100%')
      }
      .padding({right:20,left:20})
      .alignItems(VerticalAlign.Top)

    }
  }

  build() {
    Column(){

      //标题
      Row(){
        Image($r('app.media.imgleft')).width(10)
        Text("微博正文").fontSize(20  )
        Image($r('app.media.img_more')).width(25)
      }
      .height('8%')
      .borderWidth({ bottom: 1 })
      .borderColor('#ffe5e3e3')
      .padding({right:20,left:20,})
      .backgroundColor('#FAFAFA')
      .justifyContent(FlexAlign.SpaceBetween)
      .width('100%')

      //评论内容
      List(){
        ForEach((this.personalInformation),(Index:PersonalInformation)=>{
          this.BuilderComment(Index)
        })
      }
      .height('87%')
      .scrollBar(BarState.Off)

      //发表评论
      Row(){
        TextInput({placeholder:"发表评论"})
          .placeholderColor('#A6AEB7')
          .placeholderFont({ size:20 })
          .fontSize(20)
          .backgroundColor(Color.Transparent)
          .width('60%')
          .padding({top:0})
        Row({space:20}){
          Image($r('app.media.img_1')).width(25)
          Image($r('app.media.img_dz')).width(25)
          Image($r('app.media.img_fx')).width(25)
        }
        .padding({right:20,left:10})
        .justifyContent(FlexAlign.SpaceBetween)
        .width('40%')
      }

      .padding({top:5,bottom:5})
      //.position({ bottom:0,})
      .justifyContent(FlexAlign.SpaceBetween)
      .width('100%')
      .borderWidth({ top: 1 })
      .borderColor('#ffe5e3e3')
      .backgroundColor('#FFFFFF')

    }
    .height('100%')
    .width('100%')
  }
}