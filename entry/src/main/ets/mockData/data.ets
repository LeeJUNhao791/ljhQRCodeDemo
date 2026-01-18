export interface ListData{
  icon: Resource | string
  name: string
}

export const  listData: Array<ListData> = [
  {
    icon: $r('app.media.ic_my_qrcode'),
    name: '我的名片'
  },
  {
    icon: $r('app.media.ic_article'),
    name: '我的发布'
  },
  {
    icon: $r('app.media.ic_favorite'),
    name: '我的收藏'
  },
  {
    icon: $r('app.media.ic_location_item'),
    name: '我的足迹'
  },
  {
    icon: $r('app.media.ic_member_center'),
    name: '会员中心'
  },
  {
    icon: $r('app.media.ic_customer_service'),
    name: '我的客服'
  },
  {
    icon: $r('app.media.ic_setting'),
    name: '设置'
  },
]