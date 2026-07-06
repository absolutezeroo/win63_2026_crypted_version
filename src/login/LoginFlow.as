package login
{
   import com.sulake.core.assets.AssetLibrary;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.habbo.communication.HabboCommunicationManager;
   import com.sulake.habbo.communication.login.AvatarData;
   import com.sulake.habbo.communication.login.ILoginProvider;
   import com.sulake.habbo.communication.login.ILoginViewer;
   import com.sulake.habbo.communication.login.SsoTokenAvailableEvent;
   import com.sulake.habbo.communication.login.WebApiLoginProvider;
   import com.sulake.habbo.communication.login._SafeCls_79;
   import com.sulake.habbo.configuration.HabboConfigurationManager;
   import com.sulake.habbo.localization.HabboLocalizationManager;
   import com.sulake.habbo.utils.CommunicationUtils;
   import com.sulake.habbo.utils.animation.TweenUtils;
   import flash.display.Bitmap;
   import flash.display.Loader;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.ColouredButton;
   import onBoardingHcUi.LoaderUI;
   import onBoardingHcUi.LocalizedSprite;
   import onBoardingHcUi.LocalizedTextField;
   
   public class LoginFlow extends Sprite implements ILoginContext, _SafeCls_47, ILoginViewer
   {
      
      public static const LOGIN_FLOW_FINISHED_EVENT:String = "LOGIN_FLOW_FINISHED_EVENT";
      
      private static const ERROR_TYPE_IO_ERROR:String = "ioError";
      
      private static const LOGO_AREA_HEIGHT:int = 50;
      
      private static const MAIN_AREA_MARGIN:int = 5;
      
      public static const SCREEN_ENVIRONMENT:int = 1;
      
      public static const SCREEN_LOGIN:int = 2;
      
      public static const SCREEN_AVATARS:int = 3;
      
      public static const SCREEN_SSO_TOKEN:int = 4;
      
      public static var ubuntu_regular:Class = _SafeCls_133;
      
      public static var ubuntu_bold:Class = _SafeCls_128;
      
      public static var ubuntu_italic:Class = _SafeCls_131;
      
      public static var ubuntu_bold_italic:Class = _SafeCls_126;
      
      private static const habbo_logo_png:Class = _SafeCls_1118;
      
      private var _background:Background;
      
      private var _SafeStr_5373:Sprite;
      
      private var _SafeStr_6225:EnvironmentView;
      
      private var _SafeStr_4624:LoginView;
      
      private var _SafeStr_7706:SsoTokenView;
      
      private var _SafeStr_6896:AvatarView;
      
      private var _SafeStr_5769:Boolean;
      
      private var _SafeStr_5738:_SafeCls_54;
      
      private var _SafeStr_4829:Sprite;
      
      private var _mainSprite:Sprite;
      
      private var _SafeStr_7589:Sprite;
      
      private var _SafeStr_5128:HabboConfigurationManager;
      
      private var _communication:HabboCommunicationManager;
      
      private var _localization:HabboLocalizationManager;
      
      private var _SafeStr_5732:ILoginProvider;
      
      private var _ssoToken:String;
      
      private var _SafeStr_4987:ColouredButton;
      
      private var _SafeStr_6052:Loader;
      
      private var _SafeStr_5767:Loader;
      
      private var _lastFrameTime:int;
      
      public function LoginFlow(param1:Dictionary)
      {
         super();
         createFakeContext(param1);
      }
      
      public function get ssoToken() : String
      {
         return _ssoToken;
      }
      
      public function dispose() : void
      {
         removeEventListener("enterFrame",onEnterFrame);
         if(_SafeStr_5769)
         {
            return;
         }
         if(_SafeStr_5738)
         {
            _SafeStr_5738.dispose();
            _SafeStr_5738 = null;
         }
         if(_background)
         {
            removeChild(_background);
            _background.dispose();
            _background = null;
         }
         if(_mainSprite != null)
         {
            removeChild(_mainSprite);
            _mainSprite = null;
         }
         hideViews();
         _SafeStr_6225.dispose();
         _SafeStr_4624.dispose();
         _SafeStr_6896.dispose();
         _SafeStr_7706.dispose();
         _SafeStr_5732 = null;
         stage.removeChild(this);
         _SafeStr_5769 = true;
         LocalizedSprite.localizationManager = null;
         LocalizedTextField.localizationManager = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function createConfiguration(param1:_SafeCls_54) : HabboConfigurationManager
      {
         var _loc5_:XML = <manifest><library /></manifest>;
         var _loc2_:ByteArray = new HabboConfigurationCom.manifest() as ByteArray;
         var _loc3_:XML = new XML(_loc2_.readUTFBytes(_loc2_.length));
         _loc5_.library.appendChild(_loc3_.component.assets);
         var _loc4_:_SafeCls_76 = new AssetLibrary("_assetsConfiguration@");
         _loc4_.loadFromResource(_loc5_,HabboConfigurationCom);
         return new HabboConfigurationManager(param1,0,_loc4_);
      }
      
      private function createLocalization(param1:_SafeCls_54) : HabboLocalizationManager
      {
         var _loc5_:XML = <manifest><library /></manifest>;
         var _loc2_:ByteArray = new HabboLocalizationCom.manifest() as ByteArray;
         var _loc3_:XML = new XML(_loc2_.readUTFBytes(_loc2_.length));
         _loc5_.library.appendChild(_loc3_.component.assets);
         var _loc4_:_SafeCls_76 = new AssetLibrary("_assetsLocalization@");
         _loc4_.loadFromResource(_loc5_,HabboLocalizationCom);
         return new HabboLocalizationManager(param1,0,_loc4_);
      }
      
      private function createCommunication(param1:_SafeCls_54) : HabboCommunicationManager
      {
         var _loc3_:ByteArray = new HabboCommunicationCom.manifest() as ByteArray;
         var _loc4_:XML = new XML(_loc3_.readUTFBytes(_loc3_.length));
         var _loc2_:XML = <manifest><library /></manifest>;
         _loc2_.library.appendChild(_loc4_.component.assets);
         var _loc5_:_SafeCls_76 = new AssetLibrary("_assetsTemp@",_loc2_);
         _loc5_.loadFromResource(_loc2_,HabboCommunicationCom);
         return new HabboCommunicationManager(param1,0,_loc5_);
      }
      
      private function createFakeContext(param1:Dictionary) : void
      {
         _SafeStr_5738 = new FakeContext(param1);
         var _loc3_:XML = <manifest><library /></manifest>;
         var _loc2_:_SafeCls_76 = new AssetLibrary("_assetsTemp@",_loc3_);
         (_SafeStr_5738.assets as AssetLibraryCollection).addAssetLibrary(_loc2_);
         _SafeStr_5128 = createConfiguration(_SafeStr_5738);
         _localization = createLocalization(_SafeStr_5738);
         _communication = createCommunication(_SafeStr_5738);
         LocalizedSprite.localizationManager = _localization;
         LocalizedTextField.localizationManager = _localization;
         _localization.loadDefaultEmbedLocalizations(_SafeStr_5128.getProperty("environment.id"));
         _SafeStr_5732 = new WebApiLoginProvider(this);
         _SafeStr_5732.addEventListener("SSO_TOKEN_AVAILABLE",onSsoTokenAvailable);
      }
      
      private function onSsoTokenAvailable(param1:SsoTokenAvailableEvent) : void
      {
         _ssoToken = param1.ssoToken;
         dispatchEvent(new Event("LOGIN_FLOW_FINISHED_EVENT"));
      }
      
      public function initLoginWithSsoToken(param1:String, param2:String) : void
      {
         updateEnvironment(param1,false);
         _ssoToken = param2;
         dispatchEvent(new Event("LOGIN_FLOW_FINISHED_EVENT"));
      }
      
      public function init() : void
      {
         stage.addEventListener("resize",onStageResize);
         _background = new Background();
         addChild(_background);
         _SafeStr_6052 = new Loader();
         _SafeStr_6052.visible = false;
         _SafeStr_6052.alpha = 0;
         addChild(_SafeStr_6052);
         _SafeStr_5767 = new Loader();
         _SafeStr_5767.visible = false;
         _SafeStr_5767.alpha = 0;
         addChild(_SafeStr_5767);
         _SafeStr_7589 = new Sprite();
         addChild(_SafeStr_7589);
         var _loc1_:Bitmap = new habbo_logo_png();
         _loc1_.x = 40;
         _loc1_.y = 40;
         _SafeStr_7589.addChild(_loc1_);
         _mainSprite = new Sprite();
         addChild(_mainSprite);
         _mainSprite.y = 50;
         _mainSprite.x = 5;
         _SafeStr_5373 = new Sprite();
         _SafeStr_5373.x = 0;
         _SafeStr_5373.y = 50;
         _SafeStr_5373.visible = true;
         _mainSprite.addChild(_SafeStr_5373);
         _SafeStr_6225 = new EnvironmentView(this);
         _SafeStr_4624 = new LoginView(this);
         _SafeStr_6896 = new AvatarView(this);
         _SafeStr_7706 = new SsoTokenView(this);
         _SafeStr_4987 = new ColouredButton("red","X",new Rectangle(0,0,0,40),true,onClose,14211288);
         _SafeStr_6225.init();
         loadImages();
         showScreen(4);
         layoutMainElements();
         addEventListener("addedToStage",onAddedToStage);
         addEventListener("enterFrame",onEnterFrame);
      }
      
      private function loadImages() : void
      {
         ImageLoader.CreateLoader(_SafeStr_5767,getProperty("landing.view.background_right.uri"),onImageComplete);
         ImageLoader.CreateLoader(_SafeStr_6052,getProperty("landing.view.background_left.uri"),onImageComplete);
      }
      
      private function onImageComplete(param1:ImageLoaderEvent) : void
      {
         _SafeCls_51.log("Image complete: " + param1.url);
         param1.loader.visible = true;
         TweenUtils.alphaTweenVisible(param1.loader,0,1.2);
         layoutMainElements();
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener("addedToStage",onAddedToStage);
         _lastFrameTime = getTimer();
         layoutMainElements();
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         TweenUtils._SafeStr_7044.advanceTime((getTimer() - _lastFrameTime) / 1000);
         _lastFrameTime = getTimer();
      }
      
      private function onStageResize(param1:Event) : void
      {
         if(disposed)
         {
            return;
         }
         layoutMainElements();
      }
      
      private function layoutMainElements() : void
      {
         var _loc2_:int = 0;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_5769)
         {
            return;
         }
         if(_background != null)
         {
            _background.resize();
         }
         var _loc1_:int = _mainSprite.width + 20;
         if(stage.stageWidth > _loc1_)
         {
            _loc2_ = (stage.stageWidth - _loc1_) / 2;
            if(_loc2_ < 5)
            {
               _loc2_ = 5;
            }
            _mainSprite.x = _loc2_;
         }
         else
         {
            _mainSprite.x = 5;
         }
         _mainSprite.y = 50;
         _SafeStr_4987.y = 30;
         _SafeStr_4987.x = stage.stageWidth - _SafeStr_4987.width - 30;
         _SafeStr_5767.x = Math.max(400,stage.stageWidth - _SafeStr_5767.width + 50);
         _SafeStr_5767.y = stage.stageHeight - _SafeStr_5767.height + 50;
         _SafeStr_6052.x = -50;
         _SafeStr_6052.y = stage.stageHeight - _SafeStr_6052.height + 50;
      }
      
      public function showErrorMessage(param1:String) : void
      {
         var _loc4_:TextField = null;
         var _loc3_:Bitmap = null;
         if(_SafeStr_4829 == null)
         {
            _loc4_ = LoaderUI.createTextField(param1,12,16777215,true);
            LoaderUI.addEtching(_loc4_,true);
            _loc3_ = LoaderUI.createBalloon(_loc4_.width + 30,_loc4_.height + 17,-1,true,11411485,"down");
            _SafeStr_4829 = new Sprite();
            _SafeStr_4829.addChild(_loc3_);
            _SafeStr_4829.addChild(_loc4_);
            _loc4_.x = 15;
            _loc4_.y = 14;
            _mainSprite.addChild(_SafeStr_4829);
            _SafeStr_4829.x = 300;
            _SafeStr_4829.y = 300;
            _SafeStr_4829.filters = [new GlowFilter(0,0.24,6,6)];
         }
         var _loc2_:Timer = new Timer(3000,1);
         _loc2_.addEventListener("timerComplete",onHideError);
         _loc2_.start();
         _SafeStr_4829.visible = true;
      }
      
      private function onHideError(param1:TimerEvent) : void
      {
         if(_SafeStr_4829)
         {
            _SafeStr_4829.visible = false;
         }
      }
      
      public function editorFinished() : void
      {
         dispatchEvent(new Event("LOGIN_FLOW_FINISHED_EVENT"));
      }
      
      public function showScreen(param1:int) : void
      {
         hideViews();
         switch(param1 - 1)
         {
            case 0:
               _SafeStr_5373.addChild(_SafeStr_6225);
               _SafeStr_6225.init();
               break;
            case 1:
               _SafeStr_5373.addChild(_SafeStr_4624);
               _SafeStr_4624.init();
               _SafeStr_5732.init(_communication);
               break;
            case 2:
               _SafeStr_5373.addChild(_SafeStr_6896);
               _SafeStr_6896.init();
               _SafeStr_6896.baseUrl = getProperty("web.api");
               layoutMainElements();
               break;
            case 3:
               _SafeStr_5373.addChild(_SafeStr_7706);
               _SafeStr_7706.init();
         }
         layoutMainElements();
      }
      
      public function get debugText() : TextField
      {
         return null;
      }
      
      private function hideViews() : void
      {
         while(_SafeStr_5373.numChildren > 0)
         {
            _SafeStr_5373.removeChildAt(0);
         }
      }
      
      public function initLogin(param1:String, param2:String) : void
      {
         _SafeStr_5732.loginWithCredentials(param1,param2);
      }
      
      public function loginWithAvatar(param1:AvatarData) : void
      {
         _SafeStr_5732.loginWithCredentialsWeb(param1.uniqueId);
      }
      
      public function showLoginScreen() : void
      {
      }
      
      public function showRegistrationError(param1:Object) : void
      {
         showError(param1);
      }
      
      public function showInvalidLoginError(param1:Object) : void
      {
         showError(param1);
      }
      
      public function nameCheckResponse(param1:Object, param2:Boolean) : void
      {
      }
      
      public function showAccountError(param1:Object) : void
      {
         showError(param1);
      }
      
      public function showLoadingScreen() : void
      {
      }
      
      public function saveLooksError(param1:Object) : void
      {
         showError(param1);
      }
      
      public function showTOS() : void
      {
         showErrorMessage("Need to show TOS");
      }
      
      public function environmentReady() : void
      {
         _SafeStr_4624.ready();
      }
      
      public function populateCharacterList(param1:Vector.<AvatarData>) : void
      {
         showScreen(3);
         _SafeStr_6896.populateAvatars(param1);
      }
      
      public function showSelectAvatar(param1:Object) : void
      {
      }
      
      public function showPromoHabbos(param1:XML) : void
      {
      }
      
      public function showSelectRoom() : void
      {
      }
      
      public function showCaptchaError() : void
      {
         showScreen(2);
         showErrorMessage("Error with captcha");
      }
      
      private function showError(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = param1.errors;
         var _loc2_:String = _loc4_ && _loc4_.length > 0 ? _loc4_[0] : "";
         if(_loc2_ == "" && param1 != null)
         {
            if(param1.error != null)
            {
               _loc2_ = param1.error;
            }
            else if(param1.message != null)
            {
               _loc2_ = param1.message;
            }
         }
         switch(_loc2_)
         {
            case "invalid-captcha":
               showCaptchaError();
               break;
            case "login.user_banned":
               _loc3_ = "connection.login.error.banned.desc";
               break;
            case "login.blocked":
               _loc3_ = "connection.login.error.blocked.desc";
               break;
            case "unauthorized-staff-login":
               _loc3_ = "connection.login.error.unauthorized.staff";
               break;
            case "pocket.auth.login_failed":
               _loc3_ = "connection.login.error.-3.desc";
               break;
            case "pocket.auth.no_avatars":
               _loc3_ = "connection.login.missing_avatars";
               break;
            case "pocket.auth.valid_email_required":
               _loc3_ = "connection.login.missing_credentials";
               break;
            case "pocket.auth.password_required":
               _loc3_ = "connection.login.missing_credentials";
               break;
            case "pocket.auth.facebook_disabled":
               _loc3_ = "connection.login.error.facebook_disabled.desc";
               break;
            default:
               _loc3_ = "generic.error";
               break;
            case "pocket.auth.access_token_required":
               _loc3_ = "connection.login.error.facebook_accesstoken.desc";
               break;
            case "ioError":
               _loc3_ = "connection.login.error.-400.desc";
               break;
            case "account_issue":
               _loc3_ = "generic.error";
               break;
            case "pocket.auth.facebook_not_connected":
         }
         if(_loc3_ && _loc3_.length > 0)
         {
            showErrorMessage(_localization.getLocalization(_loc3_));
         }
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         var _loc3_:String = _SafeStr_5128 ? _SafeStr_5128.getProperty(param1,param2) : "";
         if(!_loc3_ || _loc3_.length == 0)
         {
            _SafeCls_51.log("[LoginFlow] Add property: " + param1);
         }
         return _loc3_;
      }
      
      public function createCaptchaView() : _SafeCls_79
      {
         addChild(_SafeStr_4987);
         var _loc1_:WebCaptchaView = new WebCaptchaView(_SafeStr_5732 as WebApiLoginProvider);
         addChild(_loc1_);
         layoutMainElements();
         return _loc1_;
      }
      
      public function captchaReady() : void
      {
         removeChild(_SafeStr_4987);
         showScreen(2);
      }
      
      private function onClose(param1:Button) : void
      {
         removeChild(_SafeStr_4987);
         _SafeStr_5732.closeCaptcha();
         showScreen(2);
      }
      
      public function updateEnvironment(param1:String, param2:Boolean) : void
      {
         if(param2)
         {
            _localization.loadDefaultEmbedLocalizations(param1);
            return;
         }
         CommunicationUtils.writeSOLProperty("environment",param1);
         _SafeStr_5128.updateEnvironmentId(param1);
         if(_SafeStr_6225)
         {
            _SafeStr_6225.updateEnvironment();
         }
         _localization.loadDefaultEmbedLocalizations(_SafeStr_5128.getProperty("environment.id"));
         _SafeCls_51.log("[LoginFlow] updated environment to: " + param1);
         _communication.updateHostParameters();
         _localization.requestLocalizationInit();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_79 = "_-I2w"
 * @identifier _SafeCls_126 = "Ubuntu-BI_ttf$eb5c4ee8d5eb9189f1223e5100411c7b-525496624"
 * @identifier _SafeCls_128 = "Ubuntu-B_ttf$b06f725143b99a48120db276b89bb03e-1695614000"
 * @identifier _SafeCls_131 = "Ubuntu-I_ttf$fc656f092008f788dd92ff7c17ea77e5-1704445257"
 * @identifier _SafeCls_133 = "Ubuntu-R_ttf$51959137ab5b6a31eb13f4e14da51fab-1737565263"
 * @identifier _SafeCls_1118 = "logo_new_png$6d13b64d33dd9875a45476d55c94853e-93072960"
 * @identifier _SafeStr_4624 = "_-J2M"
 * @identifier _SafeStr_4829 = "_-v1t"
 * @identifier _SafeStr_4987 = "_-s13"
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_5373 = "_-l1y"
 * @identifier _SafeStr_5732 = "_-gZ"
 * @identifier _SafeStr_5738 = "_-9"
 * @identifier _SafeStr_5767 = "_-fx"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6052 = "_-32S"
 * @identifier _SafeStr_6225 = "_-O1S"
 * @identifier _SafeStr_6896 = "_-a1x"
 * @identifier _SafeStr_7044 = "_-3r"
 * @identifier _SafeStr_7589 = "_-71N"
 * @identifier _SafeStr_7706 = "_-41x"
 */
