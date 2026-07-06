package com.sulake.habbo.communication.demo
{
   import _SafePkg_1712.*;
   import _SafePkg_1708.*;
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ErrorEvent;
   import com.sulake.core.runtime.events.HotelViewEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication._SafeCls_1762;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.communication.login.ILoginProvider;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.*;
   import flash.display.Stage;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.system.Capabilities;
   import flash.utils.Timer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_98 extends _SafeCls_50
   {
      
      public static const ERROR_TYPE_IO_ERROR:String = "ioError";
      
      public static const ERROR_CODE_MAINTENANCE:String = "maintenance";
      
      private static const AUTO_RECONNECT:Boolean = false;
      
      private var _SafeStr_4624:_SafeCls_1883;
      
      private var _logoutInProgress:Boolean;
      
      private var _SafeStr_9769:String;
      
      private var _incomingMessages:_SafeCls_1951;
      
      private var _communication:_SafeCls_73;
      
      private var _localization:_SafeCls_85;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5070:String;
      
      private var _SafeStr_8194:String;
      
      private var _loginName:String;
      
      private var _SafeStr_7762:String;
      
      private var _SafeStr_5732:ILoginProvider;
      
      private var _SafeStr_7056:Boolean;
      
      private var _autoLogin:Boolean;
      
      private var _SafeStr_8524:Boolean;
      
      private var _SafeStr_6742:ErrorPopupCtrl;
      
      public function _SafeCls_98(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         param1.events.addEventListener("unload",unloading);
         _SafeStr_6742 = new ErrorPopupCtrl(param1,0,param3);
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function set ssoTicket(param1:String) : void
      {
         _SafeStr_5070 = param1;
      }
      
      public function set flashClientUrl(param1:String) : void
      {
         _SafeStr_8194 = param1;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         },!isRoomViewerMode),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         },true,[{
            "type":"complete",
            "callback":onLocalizationsComplete
         },{
            "type":"LOCALIZATION_EVENT_LOCALIZATION_FAILED",
            "callback":onLocalizationFailed
         }])]);
      }
      
      override protected function initComponent() : void
      {
         _SafeCls_48.instance.events.addEventListener("COMPONENT_EVENT_ERROR",onCoreError);
         var _loc1_:Stage = context.displayObjectContainer.stage;
         if(_loc1_ != null)
         {
            _loc1_.dispatchEvent(new HotelViewEvent("HOTEL_VIEW_READY"));
         }
         _SafeStr_7056 = false;
         if(_incomingMessages)
         {
            _incomingMessages.dispose();
            if(_communication)
            {
               _communication.renewSocket();
            }
         }
         _incomingMessages = new _SafeCls_1951(this,_communication);
         context.events.addEventListener("HHVE_ERROR",onHotelViewError);
         prepareProperties();
         HabboWebTools.baseUrl = getProperty("url.prefix");
         if(_autoLogin)
         {
            initWithStoredCredentials();
         }
         else if(_SafeStr_5070)
         {
            initWithSSO(_SafeStr_5070);
         }
         else
         {
            initWithLoginView();
         }
      }
      
      override public function dispose() : void
      {
         if(_SafeCls_48.instance.events)
         {
            _SafeCls_48.instance.events.removeEventListener("COMPONENT_EVENT_ERROR",onCoreError);
         }
         if(_SafeStr_4624)
         {
            _SafeStr_4624.dispose();
            _SafeStr_4624 = null;
         }
         if(_incomingMessages)
         {
            _incomingMessages.dispose();
            _incomingMessages = null;
         }
         _localization = null;
         _communication = null;
         if(_SafeStr_6742)
         {
            _SafeStr_6742.dispose();
            _SafeStr_6742 = null;
         }
      }
      
      public function initGameSocket() : void
      {
         dispatchLoginStepEvent("HABBO_CONNECTION_EVENT_INIT");
         if(_SafeStr_5070 != null)
         {
            _communication.mode = 0;
         }
         else
         {
            _communication.mode = 0;
         }
         _communication.initConnection("habbo");
      }
      
      private function prepareProperties() : void
      {
         _localization.loadDefaultEmbedLocalizations("en");
         _loginName = CommunicationUtils.readSOLString("login");
         _SafeStr_7762 = CommunicationUtils.restorePassword();
         var _loc2_:String = CommunicationUtils.readSOLString("environment");
         var _loc3_:String = CommunicationUtils.readSOLString("loginmethod","habbo");
         var _loc6_:Boolean = CommunicationUtils.readSOLBoolean("autologin");
         var _loc5_:Boolean = CommunicationUtils.forcedAutoLoginEnabled;
         CommunicationUtils.forcedAutoLoginEnabled = false;
         var _loc4_:Array = getProperty("live.environment.list").split("/");
         if(_loc4_.indexOf(_loc2_) == -1)
         {
            _SafeCls_51.log("Missing environment, require hotel selection! " + _loc2_);
            _loc2_ = null;
            CommunicationUtils.writeSOLProperty("environment",null);
         }
         if(_loc2_ != null)
         {
            initEnvironment(_loc2_);
         }
         _SafeStr_5070 = getProperty("sso.token");
         _SafeStr_8194 = getProperty("flash.client.url");
         _SafeStr_9769 = getProperty("external.variables.txt");
         var _loc1_:Boolean = getBoolean("use.sso");
      }
      
      private function initWithStoredCredentials() : void
      {
         _communication.mode = 0;
         _SafeStr_4624.showLoadingScreen();
         var _loc1_:String = CommunicationUtils.readSOLString("environment");
         initEnvironment(_loc1_);
      }
      
      private function initWithSSO(param1:String) : void
      {
         _SafeStr_5070 = param1;
         _communication.mode = 0;
         initGameSocket();
      }
      
      private function initWithLoginView() : void
      {
         var _loc1_:String = CommunicationUtils.readSOLString("environment");
         if(_loc1_ == null || _loc1_ == "")
         {
         }
         if(_windowManager != null && !isRoomViewerMode)
         {
            _SafeCls_48.crash("Login without an SSO ticket is not supported",29);
         }
         if(_loc1_ && _loc1_ == "")
         {
            _SafeStr_5732.init(_communication);
         }
      }
      
      private function onInitLogin(param1:Event) : void
      {
         var _loc2_:_SafeCls_1762 = null;
         if(_SafeStr_4624.useWebApi)
         {
            _loc2_ = _communication.getHabboWebApiSession();
            _loc2_.login(_SafeStr_4624.name,_SafeStr_4624.password);
         }
         else
         {
            initGameSocket();
         }
      }
      
      private function onAvatarSelected(param1:Event) : void
      {
         var _loc2_:_SafeCls_1762 = null;
         if(_SafeStr_4624.useWebApi)
         {
            _loc2_ = _communication.getHabboWebApiSession();
            _loc2_.selectAvatar(_SafeStr_4624.selectedAccount.uniqueId);
         }
         else
         {
            sendTryLoginDevelopmentOnly(_SafeStr_4624.name,_SafeStr_4624.password,_SafeStr_4624.avatarId);
         }
      }
      
      private function onEnvironmentSelected(param1:Event) : void
      {
         initEnvironment(_SafeStr_4624.selectedEnvironment);
      }
      
      private function initEnvironment(param1:String) : void
      {
         setProperty("environment.id",param1);
         CommunicationUtils.writeSOLProperty("environment",param1);
         updateEnvironmentVariables(param1);
         _communication.updateHostParameters();
         _communication.resetHabboWebApiSession();
         _localization.loadDefaultEmbedLocalizations(param1);
         if(_SafeStr_4624 != null)
         {
            if(_SafeStr_4624.useWebApi)
            {
               _SafeStr_5732.init(_communication);
            }
            else
            {
               _SafeStr_4624.environmentReady();
            }
         }
      }
      
      private function onConfigurationLoaded(param1:Event) : void
      {
         _SafeCls_51.log("[HabboCommunicationDemo] Configuration Loaded!");
      }
      
      private function onConfigurationError(param1:Event) : void
      {
         var _loc2_:DataEvent = param1 as DataEvent;
         _SafeCls_51.log("[HabboCommunicationDemo] Configuration Error!");
         if(_loc2_ && _loc2_.data == "503")
         {
         }
      }
      
      private function onLocalizationsComplete(param1:Event) : void
      {
      }
      
      private function onLocalizationFailed(param1:Event) : void
      {
      }
      
      public function setSSOTicket(param1:String) : void
      {
         if(param1 && !_SafeStr_5070)
         {
            _SafeStr_5070 = param1;
            initGameSocket();
         }
      }
      
      public function sendTryLoginDevelopmentOnly(param1:String, param2:String, param3:int = 0) : void
      {
         var _loc5_:IConnection = _communication.connection;
         if(!_loc5_)
         {
            _communication.initConnection("habbo");
            _loc5_ = _communication.connection;
         }
         var _loc4_:_SafeCls_1711 = new _SafeCls_1711(param1,param2,param3);
         _loc5_.send(_loc4_);
      }
      
      public function sendConnectionParameters(param1:IConnection) : void
      {
         var _loc2_:_SafeCls_2052 = null;
         param1.send(new _SafeCls_2119(401,_SafeStr_8194,_SafeStr_9769));
         var _loc3_:String = CommunicationUtils.readSOLString("machineid");
         var _loc4_:String = CommunicationUtils.generateFingerprint();
         var _loc5_:Array = Capabilities.version.split(" ");
         param1.send(new _SafeCls_1900(_loc3_,_loc4_,_loc5_.join("/")));
         if(_SafeStr_5070 && _SafeStr_5070.length > 0)
         {
            _loc2_ = new _SafeCls_2052(_SafeStr_5070);
            param1.send(_loc2_);
         }
      }
      
      public function loginOk() : void
      {
         _SafeStr_7056 = false;
         if(_SafeStr_4624 != null)
         {
            _SafeStr_4624.closeLoginWindow();
            _SafeStr_4624.dispose();
            _SafeStr_4624 = null;
         }
         _SafeStr_8524 = false;
      }
      
      public function alert(param1:String, param2:String) : void
      {
         var titleKey:String = param1;
         var messageKey:String = param2;
         _windowManager.alert(titleKey,messageKey,0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
         {
            param1.dispose();
         });
      }
      
      public function dispatchLoginStepEvent(param1:String) : void
      {
         if(_SafeCls_50(context) == null || _SafeCls_50(context).events == null)
         {
            return;
         }
         _SafeCls_50(context).events.dispatchEvent(new Event(param1));
      }
      
      private function unloading(param1:Event) : void
      {
         _logoutInProgress = true;
      }
      
      public function onUserList(param1:Vector.<AvatarData>) : void
      {
         var _loc3_:String = null;
         var _loc2_:Timer = null;
         if(_autoLogin)
         {
            _loc3_ = CommunicationUtils.readSOLString("useruniqueid");
            if(userExists(param1,_loc3_))
            {
               _loc2_ = new Timer(500,1);
               _loc2_.addEventListener("timerComplete",onAutoSendLogin);
               _loc2_.start();
            }
            else
            {
               _SafeStr_4624.populateCharacterList(param1);
            }
         }
         else
         {
            _SafeStr_4624.populateCharacterList(param1);
         }
      }
      
      private function onAutoSendLogin(param1:TimerEvent) : void
      {
         var _loc2_:int = CommunicationUtils.readSOLInteger("userid");
         sendTryLoginDevelopmentOnly(_loginName,_SafeStr_7762,_loc2_);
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
      
      public function disconnected(param1:int, param2:String) : void
      {
         var _loc3_:String = null;
         _SafeStr_7056 = true;
         if(!_SafeStr_4624)
         {
            if(param2 == null || param2.length < 6)
            {
               param2 = _localization.getLocalization(_SafeCls_1707.resolveDisconnectedReasonLocalizationKey(param1));
            }
            _loc3_ = "connection.login.logged_out";
            _localization.registerParameter(_loc3_,"reason",param1.toString());
            _localization.registerParameter(_loc3_,"reasonName",param2);
            alert(_SafeCls_1707.resolveDisconnectedReasonLocalizationKey(param1),"${connection.login.logged_out}");
            return;
         }
         onBufferedDisconnected(param1,param2);
      }
      
      private function onBufferedDisconnected(param1:int, param2:String) : void
      {
         var _loc5_:Boolean = false;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         if(param1 == 20)
         {
            _SafeStr_4624.showInvalidLoginError(null);
         }
         else
         {
            _loc5_ = _loginName && _loginName.length && _SafeStr_7762 && _SafeStr_7762.length;
            _loc3_ = CommunicationUtils.readSOLString("loginmethod","habbo");
            _loc4_ = _loc3_ == "facebook";
            if(param1 != -3 || !_loc5_ && !_loc4_ || true)
            {
               _SafeStr_4624.showDisconnected(param1,param2);
               if(_communication)
               {
                  _communication.disconnect();
               }
            }
            else
            {
               _SafeStr_8524 = true;
               CommunicationUtils.forcedAutoLoginEnabled = true;
               initComponent();
            }
         }
      }
      
      public function handleErrorMessage(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case 0:
               localization.registerParameter("connection.server.error.desc","errorCode",String(param1));
               alert("${connection.server.error.title}","${connection.server.error.desc}");
               break;
            case 1001:
            case 1002:
            case 1003:
            case 1004:
            case 1005:
            case 1006:
            case 1007:
            case 1008:
            case 1009:
            case 1010:
            case 1011:
            case 1012:
            case 1013:
            case 1014:
            case 1015:
            case 1016:
            case 1017:
            case 1018:
            case 1019:
               _communication.connection.close();
               break;
            case 4013:
               alert("${connection.room.maintenance.title}","${connection.room.maintenance.desc}");
               break;
            default:
               localization.registerParameter("connection.server.error.desc","errorCode",String(param1));
               alert("${connection.server.error.title}","${connection.server.error.desc}");
         }
      }
      
      private function onCoreError(param1:ErrorEvent) : void
      {
         switch(param1.category)
         {
            case 30:
            case 29:
            case 1:
            case 3:
            case 20:
            case 8:
            case 12:
            case 7:
               if(param1.critical && !isExcludeFromCrashing(param1.category))
               {
                  disconnected(-2,_localization.getLocalization("disconnected.reason.maintenance"));
               }
               break;
            default:
               handleNonMaintenanceCoreError(param1);
         }
      }
      
      private function handleNonMaintenanceCoreError(param1:ErrorEvent) : void
      {
         if(param1.error != null && param1.error.errorID != param1.category)
         {
         }
         var _loc2_:Boolean = isExcludeFromWarnings(param1.category) || !param1.critical && !getBoolean("error_handling.show_error.include_non_critical");
         if(!_loc2_ && getBoolean("error_handling.show_error"))
         {
            _SafeStr_6742.onError(param1,getBoolean("error_handling.show_stacktrace"));
         }
         if(param1.critical && !isExcludeFromCrashing(param1.category) && getBoolean("error_handling.crash_on_critical_error"))
         {
            disconnected(-1,_SafeCls_1707.resolveDisconnectedReasonLocalizationKey(-1));
         }
      }
      
      private function isExcludeFromWarnings(param1:int) : Boolean
      {
         return isExcludedFromListProperty(param1,"error_handling.exclude_warnings");
      }
      
      private function isExcludeFromCrashing(param1:int) : Boolean
      {
         return isExcludedFromListProperty(param1,"error_handling.exclude_crashing");
      }
      
      private function isExcludedFromListProperty(param1:int, param2:String) : Boolean
      {
         var _loc3_:String = getProperty(param2);
         if(!_loc3_)
         {
            return false;
         }
         var _loc4_:Array = _loc3_.split(",");
         return _loc4_.indexOf(param1.toString()) != -1;
      }
      
      public function handleLoginFailedHotelClosedMessage(param1:int, param2:int) : void
      {
         if(_SafeStr_4624)
         {
            _SafeStr_4624.showDisconnectedWithText(12);
         }
      }
      
      private function updateEnvironmentVariables(param1:String) : void
      {
         var _loc4_:Array = null;
         var _loc2_:String = null;
         var _loc5_:String = null;
         _loc4_ = [];
         _loc4_.push("connection.info.host");
         _loc4_.push("connection.info.port");
         _loc4_.push("url.prefix");
         _loc4_.push("site.url");
         _loc4_.push("flash.dynamic.download.url");
         _loc4_.push("flash.dynamic.download.name.template");
         _loc4_.push("flash.dynamic.avatar.download.configuration");
         _loc4_.push("flash.dynamic.avatar.download.url");
         _loc4_.push("pocket.api");
         _loc4_.push("web.api");
         _loc4_.push("facebook.application.id");
         _loc4_.push("web.terms_of_service.link");
         for each(var _loc3_ in _loc4_)
         {
            _loc2_ = getProperty(_loc3_);
            _loc5_ = _loc3_ + "." + param1;
            if(propertyExists(_loc5_))
            {
               setProperty(_loc3_,getProperty(_loc5_));
            }
            else
            {
               setProperty(_loc3_,_loc2_);
            }
         }
      }
      
      private function onHotelViewError(param1:Event) : void
      {
         disconnected(-2,_localization.getLocalization("disconnected.reason.maintenance"));
      }
      
      public function get isRoomViewerMode() : Boolean
      {
         return HabboComponentFlags.isRoomViewerMode(flags);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_98 = "_-U1S"
 * @identifier _SafeCls_1707 = "_-OW"
 * @identifier _SafeCls_1711 = "_-P1n"
 * @identifier _SafeCls_1762 = "_-N1N"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1883 = "_-Z2i"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1900 = "_-ix"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2052 = "_-jz"
 * @identifier _SafeCls_2119 = "_-w1k"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1712 = "_-kO"
 * @identifier _SafeStr_4624 = "_-J2M"
 * @identifier _SafeStr_5070 = "_-N15"
 * @identifier _SafeStr_5732 = "_-gZ"
 * @identifier _SafeStr_6742 = "_-sn"
 * @identifier _SafeStr_7056 = "_-Cj"
 * @identifier _SafeStr_7762 = "_-J1P"
 * @identifier _SafeStr_8194 = "_-N2M"
 * @identifier _SafeStr_8524 = "_-W12"
 * @identifier _SafeStr_9769 = "_-T1h"
 */
