/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */
import CommonConstants from '../constants/CommonConstants';
import { promptAction, router } from '@kit.ArkUI';
import AccountInfo from '../viewmodel/AccountInfo';
import AccountTable from '../database/tables/AccountTable';
import { Logger } from '@ohos/common';

@Extend(TextInput)
function inputStyle() {
  .placeholderColor($r('app.color.placeholder_color'))
  .backgroundColor(($r('app.color.start_window_background')))
  .height($r('app.float.login_input_height'))
  .fontSize($r('app.float.big_text_size'))
  .padding({
    left: $r('app.float.input_padding'),
    right: $r('app.float.input_padding')
  })
}

@Extend(Text)
function blueTextStyle() {
  .fontColor($r('app.color.login_blue_text_color'))
  .fontSize($r('app.float.small_text_size'))
  .fontWeight(FontWeight.Medium)
  .margin({
    left: $r('app.float.forgot_margin'),
    right: $r('app.float.forgot_margin')
  })
}

function isLoginClickable(type: string, phone: string, account: string, code: string, oldPassword: string, password: string, repeatPassword: string): boolean {
  return (type === 'verifyLogin' && phone !== '' && code !== '') ||
    (type === 'forgotPwd' && phone !== '' && code !== '' && password !== '' && repeatPassword !== '') ||
    (type === 'updatePwd' && account !== '' && oldPassword !== '' && password !== '' && repeatPassword !== '');
}

@Entry
@Component
export struct VerifyPage {
  @State account: string = '';
  @State phone: string = '';
  @State code: string = '';
  @State password: string = '';
  @State repeatPassword: string = '';
  @State oldPassword: string = '';
  @State submitCode:string  = ''
  @State type:string=''
  @Consume('pageStack') pageStack: NavPathStack;

  @State accountList :AccountInfo[] = []
  private AccountTable = new AccountTable(() => {});
  aboutToAppear() {
    this.AccountTable.getRdbStore(() => {
      this.AccountTable.query( (result: AccountInfo[]) => {
        this.accountList = result;
      });
    });
  }

  @Builder
  divideLine() {
    Line()
      .width(CommonConstants.FULL_PARENT)
      .height($r('app.float.line_height'))
      .backgroundColor($r('app.color.line_color'))
      .margin({
        left: $r('app.float.line_margin'),
        right: $r('app.float.line_margin')
      })
  }

  build() {
    NavDestination(){
      GridRow({
        breakpoints: {
          value: ['200vp', '300vp', '400vp', '500vp', '600vp'],
          reference: BreakpointsReference.WindowSize
        }
      }) {
        GridCol({
          span: {
            xs: 12, // 在最小宽度类型设备上，栅格子组件占据的栅格容器12列，一行显示1列
            sm: 12, // 在小宽度类型设备上，栅格子组件占据的栅格容器12列，一行显示1列
            md: 12, // 在中等宽度类型设备上，栅格子组件占据的栅格容器12列，一行显示1列
            lg: 10, // 在大宽度类型设备上，栅格子组件占据的栅格容器3列，一行显示4列
            xl: 10, // 在特大宽度类型设备上，栅格子组件占据的栅格容器2列，一行显示6列
            xxl: 8 // 在超大宽度类型设备上，栅格子组件占据的栅格容器12列，一行显示6列
          },
          offset: {
            xs: 0,
            sm: 0,
            md: 0,
            lg: 1,
            xl: 1,
            xxl: 2,
          }
        }) {
          Stack({ alignContent: Alignment.TopStart }) {
            Column() {
              Image($r('app.media.startIcon'))
                .width($r('app.float.logo_image_size'))
                .height($r('app.float.logo_image_size'))
                .margin({
                  top: $r('app.float.logo_margin_top'),
                  bottom: $r('app.float.logo_margin_bottom')
                })
              Text(this.type === "verifyLogin" ? $r('app.string.login_page') : (this.type === "verifyLogin" ? $r('app.string.forgot_password') : $r('app.string.update_password')))
                .fontSize($r('app.float.page_title_text_size'))
                .fontWeight(FontWeight.Medium)
                .fontColor($r('app.color.title_text_color'))

              Text(this.type === "verifyLogin" ? $r('app.string.login_more') : $r('app.string.after_update_pwd'))
                .fontSize($r('app.float.normal_text_size'))
                .fontColor($r('app.color.login_more_text_color'))
                .margin({
                  bottom: $r('app.float.login_more_margin_bottom'),
                  top: $r('app.float.login_more_margin_top')
                })

              Column() {
                if (this.type === "updatePwd") {
                  TextInput({ placeholder: $r('app.string.account') })
                    .maxLength(CommonConstants.INPUT_ACCOUNT_LENGTH)
                    .inputStyle()
                    .onChange((value: string) => {
                      this.account = value;
                    })
                } else {
                  TextInput({ placeholder: $r('app.string.phone_number') })
                    .maxLength(CommonConstants.INPUT_ACCOUNT_LENGTH)
                    .inputStyle()
                    .onChange((value: string) => {
                      this.phone = value;
                    })
                }

                if (this.type === "verifyLogin" || this.type === "forgotPwd") {
                  this.divideLine();
                  Row(){
                    TextInput({ placeholder: $r('app.string.verify_code') })
                      .maxLength(CommonConstants.INPUT_PASSWORD_LENGTH)
                      .width(`calc(100% - 80vp)`)
                      .inputStyle()
                      .onChange((value: string) => {
                        this.code = value;
                      })
                    Text('验证码')
                      .width(80)
                      .blueTextStyle()
                      .onClick(()=>{
                        if(this.phone === ''){
                          promptAction.showToast({
                            message:'请输入手机号码！',
                            duration:CommonConstants.ADVERTISING_INTERVAL_TIME
                          })
                          return
                        }
                        let index = Math.floor(Math.random() * 3); //输出一个0到2之间的随机整数
                        this.submitCode = CommonConstants.VERIFY_NUMBER_LIST[index]
                        Logger.info("submit=========="+this.submitCode)
                        promptAction.showToast({
                          message:'验证码已生成，请在控制台中查看',
                          duration:CommonConstants.ADVERTISING_INTERVAL_TIME
                        })
                      })

                  }
                  .width(CommonConstants.FULL_PARENT)
                  .justifyContent(FlexAlign.SpaceBetween)
                }

                if (this.type === "updatePwd") {
                  this.divideLine();
                  TextInput({ placeholder: $r('app.string.oldPassword'),text:this.oldPassword })
                    .maxLength(CommonConstants.INPUT_PASSWORD_LENGTH)
                    .type(InputType.Password)
                    .inputStyle()
                    .id('oldPassword')
                    .onChange((value: string) => {
                      this.oldPassword = value;
                    })
                }

                if (this.type === "forgotPwd" || this.type === "updatePwd") {
                  this.divideLine();
                  TextInput({ placeholder: $r('app.string.newPassword'),text:this.password })
                    .maxLength(CommonConstants.INPUT_PASSWORD_LENGTH)
                    .type(InputType.Password)
                    .inputStyle()
                    .id('newPassword')
                    .onChange((value: string) => {
                      this.password = value;
                    })
                  this.divideLine();
                  TextInput({ placeholder: $r('app.string.repeatNewPassword'),text:this.repeatPassword })
                    .maxLength(CommonConstants.INPUT_PASSWORD_LENGTH)
                    .type(InputType.Password)
                    .inputStyle()
                    .id('repeatNewPassword')
                    .onChange((value: string) => {
                      this.repeatPassword = value;
                    })
                }
              }
              .padding({
                top: $r('app.float.background_text_margin'),
                bottom: $r('app.float.background_text_margin')
              })
              .width(CommonConstants.FULL_PARENT)
              .backgroundColor($r('app.color.start_window_background'))
              .borderRadius($r('app.float.background_border_radius'))

              if (this.type === "verifyLogin") {
                Row() {
                  Text($r('app.string.verify_login')).blueTextStyle()
                    .onClick(()=>{
                      this.phone = ''
                      this.code = ''
                      router.back()
                    })
                }
                .justifyContent(FlexAlign.SpaceBetween)
                .width(CommonConstants.FULL_PARENT)
                .margin({ top: $r('app.float.forgot_margin_top') })
              }

              Blank()

              Button(this.type === "verifyLogin" ? $r('app.string.login') : $r('app.string.verify_ok'), { type: ButtonType.Capsule })
                .width(CommonConstants.BUTTON_WIDTH)
                .height($r('app.float.login_button_height'))
                .fontSize($r('app.float.normal_text_size'))
                .fontWeight(FontWeight.Medium)
                .enabled(isLoginClickable(this.type, this.phone, this.account, this.code, this.oldPassword, this.password, this.repeatPassword))
                .backgroundColor(isLoginClickable(this.type, this.phone, this.account, this.code, this.oldPassword, this.password, this.repeatPassword) ? $r('app.color.login_button_color') : $r('app.color.login_button_disable'))
                .fontColor(isLoginClickable(this.type, this.phone, this.account, this.code, this.oldPassword, this.password, this.repeatPassword) ? Color.White : $r('app.color.login_font_disable'))
                .margin({
                  top: $r('app.float.login_button_margin_top'),
                  bottom: $r('app.float.login_button_margin_bottom')
                })
                .onClick(() => {
                  if (this.type !== 'verifyLogin' && this.password !== this.repeatPassword) {
                    promptAction.showToast({
                      message:'两次输入的密码不一致！',
                      duration:CommonConstants.ADVERTISING_INTERVAL_TIME
                    })
                    return;
                  }

                  if (this.type === 'updatePwd') {
                    //判断密码是否正确
                    let index = this.accountList.findIndex(v=>v.account === this.account && v.password === this.oldPassword )
                    if(index>-1){
                      let accountInfo = this.accountList[index];
                      accountInfo.password = this.password;
                      this.AccountTable.updateData(accountInfo, () => {
                        this.accountList.splice(index, 1, accountInfo);
                        promptAction.showToast({
                          message:'修改密码成功,请重新登录',
                          duration:CommonConstants.ADVERTISING_INTERVAL_TIME
                        })
                        AppStorage.set<string>('userAccount', '');
                        router.pushUrl({url:'pages/LoginPage'})
                      });
                    }else{
                      promptAction.showToast({
                        message:'请输入正确的用户名或密码！',
                        duration:CommonConstants.ADVERTISING_INTERVAL_TIME
                      })
                    }
                  } else {
                    //判断验证码是否正确
                    if(this.code === this.submitCode){
                      let index = this.accountList.findIndex(v=>v.phone === this.phone)
                      if (this.type === 'verifyLogin') {
                        if(index>-1) {
                          AppStorage.set<string>('userAccount', this.accountList[index].account);
                        } else {
                          //写入数据库
                          let accountInfo = new AccountInfo()
                          accountInfo.phone = this.phone
                          accountInfo.account = this.phone
                          accountInfo.password = this.phone
                          this.AccountTable.insertData(accountInfo, (id: number) => {
                            accountInfo.id = id;
                            this.accountList.push(accountInfo);
                          });
                          AppStorage.set<string>('userAccount', this.phone);
                        }
                        router.pushUrl({
                          url:CommonConstants.MAIN_PAGE_URL
                        })
                      } else {
                        let accountInfo = this.accountList[index];
                        accountInfo.password = this.password
                        this.AccountTable.updateData(accountInfo, () => {
                          this.accountList.splice(index, 1, accountInfo);
                          promptAction.showToast({
                            message: '重置密码成功,请重新登录',
                            duration: CommonConstants.ADVERTISING_INTERVAL_TIME
                          })
                          //this.pageStack.pushPathByName(CommonConstants.LOGIN_PAGE_URL,null)
                          router.pushUrl({url:'pages/LoginPage'})
                        });
                      }
                    }else{
                      promptAction.showToast({
                        message:'请输入正确的验证码！',
                        duration:CommonConstants.ADVERTISING_INTERVAL_TIME
                      })
                    }
                  }
                })
            }
            .backgroundColor($r('app.color.background'))
            .height(CommonConstants.FULL_PARENT)
            .width(CommonConstants.FULL_PARENT)
            .justifyContent(FlexAlign.Center)
            .padding({
              left: $r('app.float.login_padding'),
              right: $r('app.float.login_padding'),
              bottom: $r('app.float.login_page_padding_bottom')
            })

            Image($r('app.media.back'))
              .width(20)
              .height(20)
              .margin({
                top:50,
                left:20
              })
              .onClick(()=>{
                this.phone = ''
                this.code = ''
                router.back()
              })
          }
        }
        .width('100%')
        .height('100%')

      }
      .width('100%')
      .height('100%')
      .backgroundColor($r('app.color.background'))
    }
    .hideTitleBar(true)
  }

}
