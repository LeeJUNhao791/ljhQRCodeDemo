import { router } from '@kit.ArkUI';

@Entry
@Component
struct BusinessCardQRCode {
  @State message: string = 'Hello World';

  private qrName : string = 'wechat Name: Cadabra,\n phone number: 19128128256'

  build() {
    Column({space:20}){
      Row(){
        Image($r('app.media.ic_back'))
          .width(30)
          .height(30)
          .objectFit(ImageFit.Contain)
          .onClick(() => {
            router.back()
          })
      }
      .justifyContent(FlexAlign.Start)
      .width("90%")
      .margin({top:20})
      Text("我的名片")
        .fontSize(30)
        .fontWeight(FontWeight.Bold)
        .margin({top:100})
        .fontColor(Color.Orange)
      QRCode(this.qrName)
        .width(300)
        .height(300)

      Text('扫描二维码获取我的详细信息')
        .fontSize(25)
        .fontColor(Color.Grey)
    }
    .height('100%')
    .width('100%')
    .backgroundColor('#f5f5f5')
  }
}