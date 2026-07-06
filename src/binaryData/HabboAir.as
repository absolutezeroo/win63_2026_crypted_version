package
{
   import com.sulake.air.FileProxy;
   import com.sulake.air.NativeApplicationProxy;
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime._SafeCls_57;
   import com.sulake.core.runtime._SafeCls_58;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_59;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_46;
   import com.sulake.core.runtime.events.ErrorEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils.MouseWheelEnabler;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.utils._SafeCls_55;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDRoomEngine;
   import flash.desktop.NativeApplication;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.BrowserInvokeEvent;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.events.InvokeEvent;
   import flash.events.ProgressEvent;
   import flash.events.UncaughtErrorEvent;
   import flash.external.ExternalInterface;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestHeader;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   import flash.utils.setInterval;
   import login.LoginFlow;
   
   [SecureSWF(rename="false")]
   public class HabboAir extends MovieClip
   {
      
      public static const CORE_RATIO:Number = 0.6;
      
      private static const INIT_STEPS:int = 3;
      
      protected static var PROCESSLOG_ENABLED:Boolean = false;
      
      public static const ERROR_VARIABLE_IS_FATAL:String = "is_fatal";
      
      public static const ERROR_VARIABLE_CLIENT_CRASH_TIME:String = "crash_time";
      
      public static const ERROR_VARIABLE_CONTEXT:String = "error_ctx";
      
      public static const ERROR_VARIABLE_FLASH_VERSION:String = "flash_version";
      
      public static const ERROR_VARIABLE_AVERAGE_UPDATE_INTERVAL:String = "avg_update";
      
      public static const ERROR_VARIABLE_DEBUG:String = "debug";
      
      public static const ERROR_VARIABLE_DESCRIPTION:String = "error_desc";
      
      public static const ERROR_VARIABLE_CATEGORY:String = "error_cat";
      
      public static const ERROR_VARIABLE_DATA:String = "error_data";
      
      private static const RECEPTION_LOG_STEP_FUNCTION:String = "NewUserReception.logStep";
      
      private static const STEP_NUX_ENTERED:String = "NUX_ENTERED";
      
      private static const STEP_RECEPTION_EXITED:String = "RECEPTION_EXITED";
      
      private static const STEP_NUX_EXITED:String = "NUX_EXITED";
      
      private static const STEP_CLIENT_LOADED:String = "CLIENT_LOADED";
      
      public static const ERROR_CATEGORY_FINALIZE_PRELOADING:int = 9;
      
      public static const ERROR_CATEGORY_DOWNLOAD_FONT:int = 11;
      
      public static const ERROR_UNCAUGHT_ERROR:int = 40;
      
      private static const LOCKED_COMPONENT_LOG_INTERVAL_MS:int = 2000;
      
      private static const LOCKED_COMPONENT_LOG_WARNING_DELAY_MS:int = 10000;
      
      private static const SANDBOX_CRASH_URL:String = "https://sandbox.habbo.com/api/log/crash";
      
      private static const S2_ENVIRONMENT_ID:String = "s2";
      
      private static const ARGUMENT_ENVIRONMENT:String = "server";
      
      private static const ARGUMENT_SSO_TOKEN:String = "ticket";
      
      private static var _SafeStr_6806:String = "https://www.habbo.com/api/log/crash";
      
      private static var _SafeStr_9384:Boolean = false;
      
      private static const REFRESH_PERIOD_IN_MILLIS:Number = 15000;
      
      private static var _lastRequestTime:Date;
      
      private var _loadingScreen:IHabboLoadingScreen;
      
      private var _startTime:int;
      
      private var _loginFlow:LoginFlow = null;
      
      private var _SafeStr_9547:Boolean;
      
      private var _SafeStr_9714:Boolean;
      
      private var _SafeStr_10422:Boolean = true;
      
      private var _core:_SafeCls_57;
      
      private var _SafeStr_7848:int = 3;
      
      private var _loadedFiles:int = 0;
      
      private var _completedInitSteps:int = 0;
      
      private var _SafeStr_8656:Boolean = false;
      
      private var _SafeStr_9943:Boolean = false;
      
      private var _prepareCoreOnNextFrame:Boolean = false;
      
      private var _SafeStr_7893:Boolean = false;
      
      private var _SafeStr_9139:Boolean = false;
      
      private var _SafeStr_6507:int = 0;
      
      private var _SafeStr_6412:Object;
      
      private var _SafeStr_9075:Boolean = false;
      
      private var _SafeStr_4998:Dictionary;
      
      public function HabboAir()
      {
         var _loc1_:_SafeCls_1 = new _SafeCls_1();
         if(!_loc1_._SafeStr_12(this))
         {
            return;
         }
         _SafeStr_6412 = {};
         super();
         _startTime = getTimer();
         stop();
         _SafeStr_4998 = new Dictionary();
         if(stage)
         {
            onAddedToStage();
         }
         else
         {
            this.addEventListener("addedToStage",onAddedToStage);
         }
         NativeApplication.nativeApplication.addEventListener("invoke",onInvoke);
         NativeApplication.nativeApplication.addEventListener("browserInvoke",onBrowserInvoke);
         NativeApplication.nativeApplication.addEventListener("exiting",onApplicationExiting);
      }
      
      public static function trackLoginStep(param1:String, param2:String = null) : void
      {
         _SafeCls_51.log("* HabboMain Login Step: " + param1);
         if(PROCESSLOG_ENABLED)
         {
            try
            {
               if(ExternalInterface.available)
               {
                  if(param2 != null)
                  {
                     ExternalInterface.call("FlashExternalInterface.logLoginStep",param1,param2);
                  }
                  else
                  {
                     ExternalInterface.call("FlashExternalInterface.logLoginStep",param1);
                  }
               }
               else
               {
                  _SafeCls_51.log("ExternalInterface is not available, tracking is disabled");
               }
            }
            catch(e:Error)
            {
            }
         }
      }
      
      public static function reportCrash(param1:String, param2:int, param3:Boolean, param4:Error = null, param5:_SafeCls_59 = null) : void
      {
         var _loc6_:String = param4 == null ? "" : param4.getStackTrace();
         reportCrashStack(param1,param2,param3,_loc6_,param5);
      }
      
      public static function reportCrashStack(param1:String, param2:int, param3:Boolean, param4:String, param5:_SafeCls_59 = null) : void
      {
         var _loc10_:int = 0;
         if(_lastRequestTime != null && _lastRequestTime.time + 15000 > new Date().time)
         {
            return;
         }
         _lastRequestTime = new Date();
         var _loc7_:Object = {};
         _loc7_["crash_time"] = new Date().getTime().toString();
         _loc7_["is_fatal"] = param3.toString();
         _loc7_["error_ctx"] = "";
         _loc7_["flash_version"] = Capabilities.version;
         _loc7_["avg_update"] = 0;
         _loc7_["error_desc"] = param1;
         _loc7_["error_cat"] = String(param2);
         if(param4 != "")
         {
            _loc7_["error_data"] = param4;
         }
         _loc7_["debug"] = "Memory usage: " + Math.round(System.totalMemory / 1048576) + " MB";
         var _loc8_:Array = ErrorReportStorage.getParameterNames();
         var _loc9_:int = int(_loc8_.length);
         _loc10_ = 0;
         while(_loc10_ < _loc9_)
         {
            _loc7_[_loc8_[_loc10_]] = ErrorReportStorage.getParameter(_loc8_[_loc10_]);
            _loc10_++;
         }
         _loc7_["debug"] = ErrorReportStorage.getDebugData();
         if(param3)
         {
            if(!_SafeStr_9384)
            {
               _SafeStr_9384 = true;
            }
         }
         var _loc6_:URLRequest = new URLRequest(HabboAir._SafeStr_6806);
         _loc6_.method = "POST";
         _loc6_.requestHeaders.push(new URLRequestHeader("Content-Type","application/json"));
         try
         {
            _loc6_.data = JSON.stringify(_loc7_);
            new URLLoader().load(_loc6_);
         }
         catch(e:Error)
         {
            _SafeCls_51.log("Error while sending error report: " + e.message);
         }
      }
      
      private function onBrowserInvoke(param1:BrowserInvokeEvent) : void
      {
         _SafeCls_51.log("Received Browser Invoke: " + param1.arguments);
         NativeApplication.nativeApplication.removeEventListener("browserInvoke",onBrowserInvoke);
         parseArguments(param1.arguments);
      }
      
      private function onInvoke(param1:InvokeEvent) : void
      {
         NativeApplication.nativeApplication.removeEventListener("invoke",onInvoke);
         parseArguments(param1.arguments);
      }
      
      private function parseArguments(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = null;
         _SafeStr_4998 = new Dictionary();
         if(param1 && param1.length)
         {
            if(param1.length % 2 != 0)
            {
            }
            _loc2_ = param1.length / 2;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(_loc3_ * 2 + 1 < param1.length)
               {
                  _loc5_ = param1[_loc3_ * 2];
                  _loc4_ = param1[_loc3_ * 2 + 1];
                  _loc5_ = _loc5_.replace("-","");
                  if(_loc5_ == "server")
                  {
                     _loc4_ = _loc4_.replace("hh","");
                     _loc4_ = _loc4_.replace("br","pt");
                     _loc4_ = _loc4_.replace("us","en");
                     _SafeStr_4998["environment.id"] = _loc4_;
                     CommunicationUtils.writeSOLProperty("environment",_loc4_);
                  }
                  if(_loc5_ == "ticket")
                  {
                     _SafeStr_4998["sso.token"] = _loc4_;
                  }
               }
               _loc3_++;
            }
         }
         _SafeStr_9714 = true;
         tryInit();
      }
      
      private function onAddedToStage(param1:Event = null) : void
      {
         removeEventListener("addedToStage",onAddedToStage);
         _SafeStr_9547 = true;
         tryInit();
      }
      
      private function tryInit() : void
      {
         var clientFatalErrorUrl:String;
         var urlPrefix:String;
         if(!_SafeStr_9714 || !_SafeStr_9547)
         {
            return;
         }
         clientFatalErrorUrl = _SafeStr_4998["client.fatal.error.url"];
         if(clientFatalErrorUrl != null)
         {
            _SafeStr_6806 = clientFatalErrorUrl;
         }
         else
         {
            urlPrefix = _SafeStr_4998["url.prefix"];
            if(urlPrefix != null)
            {
               _SafeStr_6806 = urlPrefix + "/flash_client_error";
            }
         }
         if(isSandboxConnection())
         {
            _SafeStr_6806 = "https://sandbox.habbo.com/api/log/crash";
         }
         PROCESSLOG_ENABLED = _SafeStr_4998["processlog.enabled"] == "1";
         trackLoginStep("client.init.start");
         stage.scaleMode = "noScale";
         stage.quality = "low";
         stage.align = "TL";
         root.loaderInfo.uncaughtErrorEvents.addEventListener("uncaughtError",function(param1:UncaughtErrorEvent):void
         {
            reportCrash("Uncaught client error, eventType: " + param1.type + " errorID: " + param1.errorID + " runtime: " + (getTimer() - _startTime) / 1000 + "s",40,true,param1.error);
         });
         createLoginFlowOrLoadingScreen();
         startCoreInitializationIfPossible();
         MouseWheelEnabler.init(stage);
      }
      
      private function isSandboxConnection() : Boolean
      {
         var _loc1_:String = _SafeStr_4998["environment.id"];
         return _loc1_ != null && _loc1_.toLowerCase() == "s2";
      }
      
      private function onLoginFlowFinished(param1:Event) : void
      {
         _SafeStr_4998["sso.token"] = _loginFlow.ssoToken;
         _SafeStr_4998["environment.id"] = CommunicationUtils.readSOLString("environment");
         _loginFlow.removeEventListener("LOGIN_FLOW_FINISHED_EVENT",onLoginFlowFinished);
         _loginFlow.dispose();
         _loginFlow = null;
         _loadingScreen = null;
         createLoadingScreen();
         startCoreInitializationIfPossible();
      }
      
      private function clone(param1:Dictionary) : Dictionary
      {
         var _loc2_:Dictionary = new Dictionary();
         for(var _loc3_ in param1)
         {
            if(param1[_loc3_] is Dictionary)
            {
               _loc2_[_loc3_] = clone(param1[_loc3_]);
            }
            else
            {
               _loc2_[_loc3_] = param1[_loc3_];
            }
         }
         return _loc2_;
      }
      
      private function createLoginFlowOrLoadingScreen() : void
      {
         if(!ssoTokenAvailable && _SafeStr_10422)
         {
            _loginFlow = new LoginFlow(clone(_SafeStr_4998));
            _loginFlow.addEventListener("LOGIN_FLOW_FINISHED_EVENT",onLoginFlowFinished);
            stage.addChild(_loginFlow);
            _loginFlow.init();
            updateLoadingBarProgress();
            return;
         }
         createLoadingScreen();
      }
      
      public function createLoadingScreen() : void
      {
         _loadingScreen = new HabboLoadingScreen(stage.stageWidth,stage.stageHeight,clone(_SafeStr_4998));
         updateLoadingBarProgress();
         stage.addChild(DisplayObject(_loadingScreen));
      }
      
      private function updateLoadingBarProgress() : void
      {
         if(_loadingScreen != null)
         {
            _loadingScreen.updateLoadingBar(0.6);
         }
      }
      
      private function startCoreInitializationIfPossible() : void
      {
         if(_SafeStr_7893)
         {
            return;
         }
         if(_loadingScreen == null)
         {
            return;
         }
         _SafeStr_7893 = true;
         trackLoginStep("client.init.swf.loaded");
         logApplicationInfo();
         _SafeCls_51.log(getQualifiedClassName(_SafeCls_48) + " version: " + _SafeCls_48.version);
         addEventListener("exitFrame",onExitFrame);
         _prepareCoreOnNextFrame = true;
      }
      
      private function logApplicationInfo() : void
      {
         if(_SafeStr_9139)
         {
            return;
         }
         _SafeStr_9139 = true;
         var _loc2_:XML = NativeApplication.nativeApplication.applicationDescriptor;
         var _loc4_:Namespace = _loc2_.namespace();
         var _loc1_:String = _loc2_._loc4_::copyright;
         var _loc3_:String = _loc2_._loc4_::versionLabel;
         var _loc5_:String = _loc2_._loc4_::versionNumber;
         _SafeCls_51.log("AIR Runtime version: " + NativeApplication.nativeApplication.runtimeVersion);
         _SafeCls_51.log("Application ID: " + NativeApplication.nativeApplication.applicationID);
         _SafeCls_51.log("Copyright: " + _loc1_);
         _SafeCls_51.log("Version: " + _loc3_);
         _SafeCls_51.log("VersionNumber: " + _loc5_);
      }
      
      protected function onExitFrame(param1:Event = null) : void
      {
         if(_prepareCoreOnNextFrame)
         {
            _prepareCoreOnNextFrame = false;
            prepareCore();
            return;
         }
         if(_SafeStr_8656 && _SafeStr_9943)
         {
            disposeLoadingScreen();
            removeEventListener("exitFrame",onExitFrame);
         }
      }
      
      private function prepareCore() : void
      {
         var _loc2_:_SafeCls_46 = null;
         var _loc1_:IEventDispatcher = null;
         var _loc3_:XML = null;
         try
         {
            _loc2_ = Capabilities.playerType != "StandAlone" ? new HabboCoreErrorReporter() : null;
            _core = _SafeCls_48.instantiate(stage,1,_loc2_,_SafeStr_4998);
            _loc1_ = getCoreEventDispatcher();
            if(_loc1_ != null)
            {
               _loc1_.addEventListener("COMPONENT_EVENT_ERROR",onCoreError);
               _loc1_.addEventListener("COMPONENT_EVENT_REBOOT",onCoreReboot);
            }
            _core.prepareComponent(HabboTrackingLib);
            addEventListener("progress",onProgressEvent);
            addEventListener("complete",onCompleteEvent);
            _loc3_ = <config>
					<asset-libraries>
						<library url="hh_human_body.swf"/>
						<library url="hh_human_item.swf"/>
					</asset-libraries>
					<service-libraries/>
					<component-libraries/>
				</config>;
            _loc3_ = new XML();
            _core.readConfigDocument(_loc3_,this);
            (_core as _SafeCls_58).fileProxy = new FileProxy();
            if(_SafeCls_55.nativeApplicationProxy)
            {
               _SafeCls_55.nativeApplicationProxy.dispose();
            }
            _SafeCls_55.nativeApplicationProxy = new NativeApplicationProxy();
            _SafeStr_7848 = _core.getNumberOfFilesPending() + _core.getNumberOfFilesLoaded() + 3;
            _core.prepareComponent(CoreCommunicationFrameworkLib);
            _core.prepareComponent(HabboRoomObjectLogicLib);
            _core.prepareComponent(HabboRoomObjectVisualizationLib);
            _core.prepareComponent(RoomManagerLib);
            _core.prepareComponent(RoomSpriteRendererLib);
            _core.prepareComponent(HabboRoomSessionManagerLib);
            _core.prepareComponent(HabboAvatarRenderLib);
            _core.prepareComponent(HabboSessionDataManagerLib);
            _core.prepareComponent(HabboConfigurationCom);
            _core.prepareComponent(HabboLocalizationCom);
            _core.prepareComponent(HabboWindowManagerCom);
            _core.prepareComponent(HabboCommunicationCom);
            _core.prepareComponent(HabboCommunicationDemoCom);
            _core.prepareComponent(HabboNavigatorCom);
            _core.prepareComponent(HabboFriendListCom);
            _core.prepareComponent(HabboMessengerCom);
            _core.prepareComponent(HabboInventoryCom);
            _core.prepareComponent(HabboToolbarCom);
            _core.prepareComponent(HabboCatalogCom);
            _core.prepareComponent(HabboRoomEngineCom);
            _core.prepareComponent(HabboRoomUICom);
            _core.prepareComponent(HabboAvatarEditorCom);
            _core.prepareComponent(HabboNotificationsCom);
            _core.prepareComponent(HabboHelpCom);
            _core.prepareComponent(HabboAdManagerCom);
            _core.prepareComponent(HabboModerationCom);
            _core.prepareComponent(HabboUserDefinedRoomEventsCom);
            _core.prepareComponent(HabboSoundManagerFlash10Com);
            _core.prepareComponent(HabboQuestEngineCom);
            _core.prepareComponent(HabboFriendBarCom);
            _core.prepareComponent(HabboGroupsCom);
            _core.prepareComponent(HabboGamesCom);
            _core.prepareComponent(HabboFreeFlowChatCom);
            _core.prepareComponent(HabboDiscordCom);
            _core.prepareComponent(HabboNewNavigatorCom);
            addInitializationProgressListeners();
            startLockedComponentLogging();
         }
         catch(error:Error)
         {
            HabboAir.trackLoginStep("client.init.core.fail");
            HabboAir.reportCrash("Failed to prepare the core: " + error.message,10,true,error);
            showLoadingError("Failed to prepare the core: " + error.message,10);
            _SafeCls_48.dispose();
         }
      }
      
      private function updateProgressBar() : void
      {
         var _loc1_:Number = NaN;
         if(_loadingScreen != null)
         {
            _loc1_ = 0.6 + (_completedInitSteps + _loadedFiles) / _SafeStr_7848 * (1 - 0.6);
            _loadingScreen.updateLoadingBar(_loc1_);
         }
      }
      
      private function onProgressEvent(param1:ProgressEvent) : void
      {
         _loadedFiles = _core.getNumberOfFilesLoaded();
         updateProgressBar();
      }
      
      private function onCompleteEvent(param1:Event) : void
      {
         removeEventListener("progress",onProgressEvent);
         removeEventListener("complete",onCompleteEvent);
         initializeCore();
      }
      
      private function initializeCore() : void
      {
         HabboAir.trackLoginStep("client.init.core.init");
         try
         {
            _core.initialize();
            if(ExternalInterface.available)
            {
               ExternalInterface.addCallback("unloading",unloading);
            }
         }
         catch(error:Error)
         {
            HabboAir.trackLoginStep("client.init.core.fail");
            showLoadingError("Failed to initialize the core: " + error.message,10);
            _SafeCls_48.crash("Failed to initialize the core: " + error.message,10,error);
         }
      }
      
      private function showLoadingError(param1:String, param2:int = -1) : void
      {
         removeEventListener("exitFrame",onExitFrame);
         removeEventListener("progress",onProgressEvent);
         removeEventListener("complete",onCompleteEvent);
         stopLockedComponentLogging();
         _prepareCoreOnNextFrame = false;
         _SafeStr_7893 = false;
         if(_loadingScreen != null && !_loadingScreen.disposed)
         {
            _loadingScreen.showError(formatLoadingErrorMessage(param1,param2));
         }
      }
      
      private function formatLoadingErrorMessage(param1:String, param2:int) : String
      {
         var _loc3_:String = null;
         var _loc6_:String = (param1 == null ? "" : param1.replace(/\s+/g," ").replace(/^\s+|\s+$/g,"")).toLowerCase();
         if(param2 == 8 || param2 == 7 || _loc6_.indexOf("gamedata") > -1 || _loc6_.indexOf("product data") > -1 || _loc6_.indexOf("localization") > -1)
         {
            _loc3_ = "Failed to download required game data.\nPlease check your connection and restart the client.";
         }
         else if(param2 == 2 || param2 == 5 || _loc6_.indexOf("download") > -1)
         {
            _loc3_ = "Failed to download required client libraries.\nPlease check your connection and restart the client.";
         }
         else
         {
            _loc3_ = "Client startup failed.\nPlease restart the client.";
         }
         return _loc3_;
      }
      
      private function getCoreEventDispatcher() : IEventDispatcher
      {
         var _loc1_:_SafeCls_54 = _core as _SafeCls_54;
         return _loc1_ != null ? _loc1_.events : null;
      }
      
      public function unloading() : void
      {
         var _loc1_:IEventDispatcher = null;
         try
         {
            if(_core && !_core.disposed)
            {
               ErrorReportStorage.addDebugData("Unload","Client unloading started");
               _loc1_ = getCoreEventDispatcher();
               if(_loc1_ != null)
               {
                  _loc1_.dispatchEvent(new Event("unload"));
               }
            }
         }
         catch(error:Error)
         {
         }
      }
      
      public function onCoreError(param1:Event) : void
      {
         var _loc4_:String = "Unknown core error";
         var _loc3_:int = -1;
         var _loc5_:Boolean = false;
         var _loc2_:Error = null;
         var _loc6_:ErrorEvent = param1 as ErrorEvent;
         if(_loc6_ != null)
         {
            _loc4_ = _loc6_.message;
            _loc3_ = _loc6_.category;
            _loc5_ = _loc6_.critical;
            _loc2_ = _loc6_.error;
         }
         _SafeCls_51.log("onCoreError type=" + param1.type + " critical=" + _loc5_ + " category=" + _loc3_ + " message=" + _loc4_);
         if(_loc5_ && _loadingScreen != null && !_loadingScreen.disposed)
         {
            showLoadingError(_loc4_,_loc3_);
         }
         if(_loc5_)
         {
            HabboAir.reportCrash(_loc4_,_loc3_,true,_loc2_);
         }
      }
      
      private function onApplicationExiting(param1:Event) : void
      {
         shutdownCore();
      }
      
      private function shutdownCore() : void
      {
         if(_SafeStr_9075)
         {
            return;
         }
         _SafeStr_9075 = true;
         stopLockedComponentLogging();
         unloading();
         NativeApplication.nativeApplication.removeEventListener("exiting",onApplicationExiting);
         var _loc1_:IEventDispatcher = getCoreEventDispatcher();
         if(_loc1_ != null)
         {
            _loc1_.removeEventListener("COMPONENT_EVENT_ERROR",onCoreError);
            _loc1_.removeEventListener("COMPONENT_EVENT_REBOOT",onCoreReboot);
            _loc1_.removeEventListener("COMPONENT_EVENT_RUNNING",onCoreRunning);
         }
         _SafeCls_48.dispose();
         _core = null;
      }
      
      private function onCoreReboot(param1:Event) : void
      {
         _SafeCls_51.log("Reboot application! " + System.privateMemory,System.totalMemory,System.totalMemoryNumber);
         shutdownCore();
         _SafeCls_51.log("Application ready for restart! " + System.privateMemory,System.totalMemory,System.totalMemoryNumber);
         NativeApplication.nativeApplication.exit(1);
      }
      
      private function simpleQueueInterface(param1:IID, param2:Function) : void
      {
         var _loc3_:Object = _core.queueInterface(param1,param2);
         if(_loc3_ != null)
         {
            param2(param1,_loc3_);
         }
      }
      
      private function addInitializationProgressListeners() : void
      {
         var coreEvents:IEventDispatcher;
         simpleQueueInterface(new IIDHabboLocalizationManager(),function(param1:IID, param2:_SafeCls_50):void
         {
            param2.events.addEventListener("complete",onLocalizationComplete);
         });
         simpleQueueInterface(new IIDHabboConfigurationManager(),onConfigurationComplete);
         simpleQueueInterface(new IIDRoomEngine(),function(param1:IID, param2:_SafeCls_50):void
         {
            param2.events.addEventListener("REE_ENGINE_INITIALIZED",onRoomEngineReady);
         });
         coreEvents = getCoreEventDispatcher();
         if(coreEvents != null)
         {
            coreEvents.addEventListener("COMPONENT_EVENT_RUNNING",onCoreRunning);
         }
      }
      
      private function startLockedComponentLogging() : void
      {
         if(_SafeStr_6507 != 0)
         {
            return;
         }
         if(!(_core is _SafeCls_58))
         {
            return;
         }
         _SafeStr_6507 = setInterval(logLockedComponents,2000);
         logLockedComponents();
      }
      
      private function stopLockedComponentLogging() : void
      {
         if(_SafeStr_6507 != 0)
         {
            clearInterval(_SafeStr_6507);
            _SafeStr_6507 = 0;
         }
         _SafeStr_6412 = {};
      }
      
      private function logLockedComponents() : void
      {
         var _loc6_:String = null;
         var _loc10_:* = undefined;
         var _loc2_:String = null;
         var _loc7_:Object = null;
         if(!(_core is _SafeCls_58))
         {
            stopLockedComponentLogging();
            return;
         }
         var _loc4_:_SafeCls_58 = _core as _SafeCls_58;
         var _loc8_:Array = _loc4_.getLockedComponents();
         if(_loc8_.length == 0)
         {
            stopLockedComponentLogging();
            return;
         }
         var _loc3_:int = getTimer();
         var _loc5_:Object = {};
         for each(var _loc1_ in _loc8_)
         {
            _loc6_ = getQualifiedClassName(_loc1_);
            _loc10_ = _loc1_.requiredDependencyIids;
            _loc2_ = _loc10_ != null && _loc10_.length > 0 ? _loc10_.join(", ") : "dependencies to finish";
            _loc7_ = _SafeStr_6412[_loc6_];
            if(!_loc7_)
            {
               _loc7_ = {
                  "firstSeen":_loc3_,
                  "lastReport":0,
                  "description":_loc2_
               };
               _SafeStr_6412[_loc6_] = _loc7_;
            }
            else if(_loc7_.description != _loc2_)
            {
               _SafeCls_51.log("[CoreInit] Component " + _loc6_ + " dependency wait updated to: " + _loc2_);
               _loc7_.description = _loc2_;
               _loc7_.lastReport = 0;
            }
            _loc5_[_loc6_] = true;
            if(_loc3_ - _loc7_.firstSeen >= 10000 && _loc3_ - _loc7_.lastReport >= 10000)
            {
               _SafeCls_51.log("[CoreInit] Component " + _loc6_ + " still locked after " + ((_loc3_ - _loc7_.firstSeen) / 1000).toFixed(1) + "s, waiting for: " + _loc2_);
               _loc7_.lastReport = _loc3_;
            }
         }
         for(var _loc9_ in _SafeStr_6412)
         {
            if(!_loc5_[_loc9_])
            {
               delete _SafeStr_6412[_loc9_];
            }
         }
      }
      
      private function onLocalizationComplete(param1:Event) : void
      {
         HabboAir.trackLoginStep("client.init.localization.loaded");
         _completedInitSteps = _completedInitSteps + 1;
         updateProgressBar();
      }
      
      private function onConfigurationComplete(param1:IID, param2:_SafeCls_50) : void
      {
         HabboAir.trackLoginStep("client.init.config.loaded");
         _completedInitSteps = _completedInitSteps + 1;
         updateProgressBar();
      }
      
      private function onRoomEngineReady(param1:Event) : void
      {
         _SafeStr_8656 = true;
         HabboAir.trackLoginStep("client.init.room.ready");
         if(_core.getInteger("spaweb",0) == 1)
         {
            startSendingHeartBeat();
         }
      }
      
      private function startSendingHeartBeat() : void
      {
         sendHeartBeat();
         setInterval(sendHeartBeat,10000);
      }
      
      private function sendHeartBeat() : void
      {
         HabboWebTools.sendHeartBeat();
      }
      
      private function onCoreRunning(param1:Event) : void
      {
         _SafeStr_9943 = true;
         HabboAir.trackLoginStep("client.init.core.running");
         _completedInitSteps = _completedInitSteps + 1;
         updateProgressBar();
      }
      
      private function disposeLoadingScreen() : void
      {
         stopLockedComponentLogging();
         if(_loadingScreen != null)
         {
            _loadingScreen.dispose();
            if(DisplayObject(_loadingScreen).parent)
            {
               DisplayObject(_loadingScreen).parent.removeChild(DisplayObject(_loadingScreen));
            }
            _loadingScreen = null;
         }
         var _loc1_:IEventDispatcher = getCoreEventDispatcher();
         if(_loc1_ != null)
         {
            _loc1_.removeEventListener("COMPONENT_EVENT_RUNNING",onCoreRunning);
         }
      }
      
      private function get ssoTokenAvailable() : Boolean
      {
         var _loc1_:String = _SafeStr_4998["sso.token"];
         return _loc1_ != null && _loc1_.length > 0;
      }
   }
}

import com.sulake.core.runtime._SafeCls_59;
import com.sulake.core.runtime._SafeCls_46;

class HabboCoreErrorReporter implements _SafeCls_46
{
   
   private var _logger:_SafeCls_59;
   
   public function HabboCoreErrorReporter()
   {
      super();
   }
   
   public function logError(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : void
   {
      HabboAir.reportCrash(param1,param3,param2,param4,_logger);
   }
   
   public function set errorLogger(param1:_SafeCls_59) : void
   {
      _logger = param1;
   }
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1 = "_o_-_--"
 * @identifier _SafeCls_46 = "_-z1Z"
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_55 = "_-lW"
 * @identifier _SafeCls_57 = "_-41t"
 * @identifier _SafeCls_58 = "_-4v"
 * @identifier _SafeCls_59 = "_-cs"
 * @identifier _SafeStr_12 = "_o_---_"
 * @identifier _SafeStr_4998 = "_-u1G"
 * @identifier _SafeStr_6412 = "_-Fk"
 * @identifier _SafeStr_6507 = "_-aB"
 * @identifier _SafeStr_6806 = "_-82u"
 * @identifier _SafeStr_7848 = "_-Te"
 * @identifier _SafeStr_7893 = "_-12q"
 * @identifier _SafeStr_8656 = "_-v1J"
 * @identifier _SafeStr_9075 = "_-k1t"
 * @identifier _SafeStr_9139 = "_-b1z"
 * @identifier _SafeStr_9384 = "_-B23"
 * @identifier _SafeStr_9547 = "_-Qu"
 * @identifier _SafeStr_9714 = "_-6N"
 * @identifier _SafeStr_9943 = "_-a7"
 * @identifier _SafeStr_10422 = "_-Su"
 */
