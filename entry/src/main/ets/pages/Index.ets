import router from '@ohos.router';
import {ListData , listData} from '../mockData/data'

@Entry
@Component
struct Index {
  private list: Array<ListData> = listData

  build() {
    Column({space : 20}){
      //用户信息
      Row({space : 10}){
        Image($r('app.media.person'))
          .width(60)
          .height(60)
          .borderRadius(60)

        Text('个人信息')
          .fontWeight(FontWeight.Bold)
          .fontSize(18)
          .fontColor(Color.Orange)
      }
      .width('100%')
      .padding(10)
      .justifyContent(FlexAlign.Start)
      .backgroundColor('#fff')
      .onClick(() => {
        router.pushUrl({
          url: 'pages/UserMsgPage'
        })
      })

      //列表
      List({space : 22}){
        ForEach(this.list,(item:ListData,index) => {
          ListItem(){
            this.listItemBox(item.icon,item.name)
          }
          .onClick(() => {
            index === 0 && router.pushUrl({
              url: 'pages/BusinessCardQRCode'
            })
          })
        })
      }
      .divider({
        strokeWidth:8,
        color:'#eee'
      })
      .backgroundColor('#fff')
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#eee')
  }

  @Builder
  listItemBox(img: Resource | string, title: string){
    Row(){
      Row({space:4}){
        //图标
        Image(img).width(28)
        //文字
        Text(title)
          .fontSize(18)
      }
      .layoutWeight(1)

      //跳转图标
      Image($r('app.media.ic_arrow_right')).width(24)
    }
    .padding(10)
  }
}
