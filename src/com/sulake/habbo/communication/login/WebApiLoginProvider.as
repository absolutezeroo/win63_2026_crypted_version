package com.sulake.habbo.communication.login
{
   import com.sulake.habbo.communication._SafeCls_83;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication._SafeCls_1762;
   import com.sulake.habbo.utils.CommunicationUtils;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class WebApiLoginProvider extends EventDispatcher implements _SafeCls_83, ILoginProvider, _SafeCls_82
   {
      
      public static const ERROR_TYPE_IO_ERROR:String = "ioError";
      
      public static const ERROR_CODE_MAINTENANCE:String = "maintenance";
      
      private static const AUTO_RECONNECT:Boolean = false;
      
      private static const POCKET_MODE_LOGIN_AND_REGISTER:int = 1;
      
      private static const _SafeStr_11598:int = 2;
      
      private var _communication:_SafeCls_73;
      
      private var _SafeStr_5986:String;
      
      private var _SafeStr_4624:ILoginViewer;
      
      private var _pendingLoginError:Object;
      
      private var _autoLogin:Boolean = false;
      
      private var _localizationLoaded:Boolean;
      
      private var _SafeStr_7056:Boolean;
      
      private var _SafeStr_8524:Boolean;
      
      private var _pocketSessionMode:int = 1;
      
      private var _name:String;
      
      private var _SafeStr_7762:String;
      
      private var _SafeStr_10192:int;
      
      private var _SafeStr_10266:String;
      
      private var _ssoToken:String;
      
      private var _SafeStr_4595:_SafeCls_1762;
      
      private var _SafeStr_6816:_SafeCls_79;
      
      public function WebApiLoginProvider(param1:ILoginViewer)
      {
         super();
         _SafeStr_4624 = param1;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function init(param1:_SafeCls_73) : void
      {
         _communication = param1;
         var _loc2_:String = getProperty("web.api");
         _SafeCls_51.log("[WebApiLoginProvider] Init with: " + _loc2_);
         if(_loc2_ != null)
         {
            _communication.createHabboWebApiSession(this,_loc2_);
         }
         _SafeStr_4595 = createHabboWebApiSession();
         initHabboWebApiSession();
      }
      
      public function loginWithCredentials(param1:String, param2:String, param3:int = 0) : void
      {
         _name = param1;
         _SafeStr_7762 = param2;
         _SafeStr_10192 = param3;
         if(_SafeStr_4595)
         {
            _SafeStr_4595.login(param1,param2);
         }
         else
         {
            _SafeCls_51.log("[WebApiLoginProvider] Login not available");
         }
      }
      
      public function loginWithCredentialsWeb(param1:String) : void
      {
         _SafeStr_10266 = param1;
         if(_SafeStr_4595)
         {
            _SafeStr_4595.selectAvatar(param1);
         }
         else
         {
            _SafeCls_51.log("[WebApiLoginProvider] Login not available");
         }
      }
      
      private function createHabboWebApiSession() : _SafeCls_1762
      {
         var _loc2_:_SafeCls_1762 = _communication.getHabboWebApiSession();
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            _loc2_ = null;
         }
         var _loc1_:String = getProperty("web.api");
         if(_loc1_ == "")
         {
            _loc1_ = getProperty("url.prefix");
            _loc1_ = _loc1_.replace("http:","https:");
         }
         return _communication.createHabboWebApiSession(this,_loc1_);
      }
      
      private function initHabboWebApiSession() : void
      {
         if(_SafeStr_4595)
         {
            _SafeStr_4595.hello();
            return;
         }
         throw new Error("Tried to init null IHabboWebApiSession");
      }
      
      public function habboWebApiError(param1:String, param2:int, param3:String, param4:Object, param5:Boolean = false) : void
      {
         var _loc8_:Boolean = false;
         _SafeCls_51.log("[WebApiLoginProvider] Api Error: id: " + param1 + " type: " + param3 + " captcha: " + param5);
         if((param4 && param4.error ? param4.error : "") == "maintenance")
         {
         }
         var _loc9_:Boolean = false;
         if(param3 == "ioError")
         {
            _loc9_ = true;
         }
         var _loc6_:_SafeCls_1762 = _communication.getHabboWebApiSession();
         switch(param1)
         {
            case "/api/ssotoken":
               if(_autoLogin)
               {
                  _loc9_ = true;
                  _loc6_.login(_name,_SafeStr_7762);
               }
            case "/api/public/info/hello":
               _SafeStr_4624.showLoginScreen();
               break;
            case "/api/public/registration/new":
               _SafeStr_4624.showRegistrationError(param4);
               break;
            case "/api/ssotoken":
               _SafeCls_51.log("[WebApiLoginProvider] There was an error getting the SSO-token (is this an employee account?)...");
               _SafeStr_4624.showInvalidLoginError(param4);
               break;
            case "/api/user/avatars":
               _SafeCls_51.log("[WebApiLoginProvider] There was an error getting the Avatars");
               _SafeStr_4624.showInvalidLoginError(param4);
               break;
            case "/api/newuser/name/check":
            case "/api/newuser/name/select":
               _SafeCls_51.log("[WebApiLoginProvider] There was an error checking name");
               _SafeStr_4624.nameCheckResponse(param4,param1 == "/api/newuser/name/check");
               break;
            case "/api/public/authentication/login":
            case "/api/public/authentication/facebook":
            case "/api/force/tos-accept":
               _SafeCls_51.log("[WebApiLoginProvider] There was an error authorizing connection...");
               if(param4 != null && (param4.message != null || param4.error != null || param4.errors != null))
               {
                  if(param5)
                  {
                     _loc8_ = param4.captcha == true && param4.message == "invalid-captcha";
                     if(!_loc8_)
                     {
                        _pendingLoginError = param4;
                     }
                     showCaptchaView();
                     break;
                  }
                  _SafeStr_4624.showInvalidLoginError(param4);
                  break;
               }
               if(param5)
               {
                  showCaptchaView();
                  break;
               }
               _SafeStr_4624.showInvalidLoginError(null);
               break;
            case "/api/user/avatars/select":
               _SafeCls_51.log("[WebApiLoginProvider] There was an error selecting avatar");
               if(_loc6_)
               {
                  _SafeStr_4624.showAccountError(param4);
                  _SafeStr_4624.showLoadingScreen();
                  _loc6_.avatars();
                  break;
               }
               _SafeStr_4624.showInvalidLoginError(param4);
               break;
            case "/api/newuser/room/select":
               _SafeCls_51.log("[WebApiLoginProvider] There was an error selecting home room.");
               break;
            case "/api/user/look/save":
               _SafeStr_4624.saveLooksError(param4);
               break;
            default:
               _SafeCls_51.log("[WebApiLoginProvider] Did not process Habbo API message: " + param1);
         }
         if(!_loc9_)
         {
            _autoLogin = false;
         }
      }
      
      public function onUserList(param1:Vector.<AvatarData>) : void
      {
         var _loc2_:String = null;
         if(_autoLogin)
         {
            _loc2_ = CommunicationUtils.readSOLString("useruniqueid");
            if(!userExists(param1,_loc2_))
            {
               _SafeStr_4624.populateCharacterList(param1);
            }
         }
         else
         {
            _SafeStr_4624.populateCharacterList(param1);
         }
      }
      
      public function habboWebApiResponse(param1:String, param2:Object) : void
      {
         var _loc5_:String = null;
         var _loc8_:Array = null;
         var _loc7_:* = undefined;
         var _loc4_:int = 0;
         _SafeCls_51.log("[WebApiLoginProvider] Got Habbo Web Api Response: " + param1,param2);
         var _loc6_:_SafeCls_1762 = _communication.getHabboWebApiSession();
         if(_loc6_ == null)
         {
            return;
         }
         if(param2 != null && param2.force != null && param2.force is Array)
         {
            _loc8_ = param2.force as Array;
            if(_loc8_.indexOf("TOS") > -1)
            {
               _SafeStr_4624.showTOS();
               return;
            }
            if(_loc8_.indexOf("EMAIL") > -1 || _loc8_.indexOf("PASSWORD") > -1)
            {
               _SafeStr_4624.showInvalidLoginError({"errors":["account_issue"]});
               return;
            }
         }
         switch(param1)
         {
            case "/api/public/info/hello":
               if(_pocketSessionMode == 1)
               {
               }
               if(_autoLogin)
               {
                  _loc6_.ssoToken();
                  break;
               }
               _SafeStr_4624.environmentReady();
               break;
            case "/api/user/avatars/select":
               if(_pocketSessionMode != 2)
               {
                  _loc6_.ssoToken();
               }
               break;
            case "/api/public/authentication/login":
            case "/api/public/authentication/facebook":
            case "/api/force/tos-accept":
               _loc5_ = param1 == "/api/public/authentication/login" ? "habbo" : "facebook";
               CommunicationUtils.writeSOLProperty("loginmethod",_loc5_);
               fetchAvatars();
               break;
            case "/api/user/avatars":
               if(_pocketSessionMode != 2)
               {
                  _loc7_ = new Vector.<AvatarData>(0);
                  for each(var _loc3_ in param2)
                  {
                     _loc7_.push(new AvatarData(_loc3_));
                  }
                  if(_loc7_.length == 1)
                  {
                     CommunicationUtils.writeSOLProperty("useruniqueid",_loc7_[0].uniqueId);
                     _loc6_.selectAvatar(_loc7_[0].uniqueId);
                     break;
                  }
                  if(!_autoLogin)
                  {
                     _SafeStr_4624.populateCharacterList(_loc7_);
                  }
               }
               break;
            case "/api/ssotoken":
               _ssoToken = param2["ssoToken"];
               _pocketSessionMode = 2;
               dispatchEvent(new SsoTokenAvailableEvent("SSO_TOKEN_AVAILABLE",_ssoToken));
               break;
            case "/api/public/registration/new":
               if(param2 != null)
               {
                  _loc4_ = parseInt(param2.id);
                  CommunicationUtils.writeSOLProperty("userid",_loc4_.toString());
               }
               _SafeStr_4624.showSelectAvatar(param2);
               break;
            case "/api/public/lists/hotlooks":
               _SafeStr_4624.showPromoHabbos(param2 as XML);
               break;
            case "/api/newuser/name/select":
            case "/api/newuser/name/check":
               _SafeStr_4624.nameCheckResponse(param2,param1 == "/api/newuser/name/check");
               break;
            case "/api/user/look/save":
               _SafeStr_4624.showSelectRoom();
               break;
            case "/api/newuser/room/select":
               CommunicationUtils.writeSOLProperty("loginmethod","habbo");
               fetchAvatars();
         }
      }
      
      public function habboWebApiRawResponse(param1:String, param2:Object) : void
      {
      }
      
      public function closeCaptcha() : void
      {
         removeCaptchaView();
      }
      
      private function showCaptchaView() : void
      {
         _SafeStr_6816 = _SafeStr_4624.createCaptchaView();
         if(_SafeStr_6816 == null)
         {
            _SafeStr_4624.showCaptchaError();
         }
      }
      
      public function handleCaptchaError() : void
      {
         removeCaptchaView();
         _SafeStr_4624.showCaptchaError();
      }
      
      public function handleCaptchaResult(param1:String) : void
      {
         removeCaptchaView();
         _SafeStr_4624.captchaReady();
         if(_pendingLoginError)
         {
            _SafeStr_4624.showInvalidLoginError(_pendingLoginError);
            _pendingLoginError = null;
         }
         if(param1 == null || _SafeStr_4595 == null)
         {
            _SafeStr_4624.showCaptchaError();
            return;
         }
         var _loc2_:Boolean = _SafeStr_4595.setCaptchaToken(param1);
      }
      
      private function removeCaptchaView() : void
      {
         if(_SafeStr_6816 != null)
         {
            _SafeStr_6816.dispose();
            _SafeStr_6816 = null;
         }
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         return _SafeStr_4624.getProperty(param1,param2);
      }
      
      private function userExists(param1:Vector.<AvatarData>, param2:String) : Boolean
      {
         for each(var _loc3_ in param1)
         {
            if(_loc3_.uniqueId == param2)
            {
               return true;
            }
         }
         return false;
      }
      
      private function fetchAvatars() : void
      {
         var _loc1_:String = null;
         if(_SafeStr_4595 == null)
         {
            return;
         }
         if(_autoLogin)
         {
            _loc1_ = CommunicationUtils.readSOLString("useruniqueid");
            if(_loc1_)
            {
               _SafeStr_4595.selectAvatar(_loc1_);
            }
            else
            {
               _SafeStr_4595.avatars();
            }
         }
         else if(_pocketSessionMode == 1)
         {
            _SafeStr_4595.avatars();
         }
      }
      
      public function selectAvatar(param1:int) : void
      {
      }
      
      public function selectAvatarUniqueid(param1:String) : void
      {
         if(_SafeStr_4595 == null)
         {
            return;
         }
         _SafeStr_4595.selectAvatar(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_79 = "_-I2w"
 * @identifier _SafeCls_82 = "_-G2e"
 * @identifier _SafeCls_83 = "_-813"
 * @identifier _SafeCls_1762 = "_-N1N"
 * @identifier _SafeStr_4595 = "_-wD"
 * @identifier _SafeStr_4624 = "_-J2M"
 * @identifier _SafeStr_5986 = "_-tJ"
 * @identifier _SafeStr_6816 = "_-H2d"
 * @identifier _SafeStr_7056 = "_-Cj"
 * @identifier _SafeStr_7762 = "_-J1P"
 * @identifier _SafeStr_8524 = "_-W12"
 * @identifier _SafeStr_10192 = "_-m2"
 * @identifier _SafeStr_10266 = "_-92Q"
 * @identifier _SafeStr_11598 = "_-s1T"
 */
