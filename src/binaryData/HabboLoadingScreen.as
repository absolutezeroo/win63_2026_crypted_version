package
{
   import com.sulake.core.assets.AssetLibrary;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.habbo.configuration.HabboConfigurationManager;
   import com.sulake.habbo.localization.HabboLocalizationManager;
   import flash.desktop.NativeApplication;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.text.TextField;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import onBoardingHcUi.LoaderUI;
   import splash.PhotoSplashScreen;
   
   public class HabboLoadingScreen extends Sprite implements _SafeCls_47, IHabboLoadingScreen
   {
      
      private static const _SafeStr_10693:int = 28;
      
      public static const LOADING_BAR_WIDTH:int = 400;
      
      public static const LOADING_BAR_HEIGHT:int = 25;
      
      public static const LOADING_BAR_BORDER_WIDTH:int = 2;
      
      public static const LOADING_BAR_BORDER_SPACING:int = 2;
      
      public static const CONTAINER:String = "container";
      
      public static const FILE_LOADING_BAR:String = "fileLoadingBar";
      
      public static const FILE_BAR_SPRITE:String = "fileBarSprite";
      
      public static const PHOTO_SPLASH_SCREEN:String = "photoSplashScreen";
      
      public static const BACKGROUND:String = "background";
      
      public static const _SafeStr_11128:String = "habboLogo";
      
      public static const _SafeStr_10405:String = "textField";
      
      public static const VERSION_TEXT_FIELD:String = "versionTextField";
      
      public static const _SafeStr_11622:String = "loadingNumberTextField";
      
      public static const ERROR_TEXT_FIELD:String = "errorTextField";
      
      private var _SafeStr_5148:Timer;
      
      private var _SafeStr_6014:int = 0;
      
      private var _SafeStr_8477:PhotoSplashScreen;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6675:int = 0;
      
      private var _SafeStr_7591:String = null;
      
      private var _SafeStr_5738:_SafeCls_54;
      
      private var _SafeStr_5128:HabboConfigurationManager;
      
      private var _localization:HabboLocalizationManager;
      
      private var _SafeStr_8132:Boolean = false;
      
      public function HabboLoadingScreen(param1:int, param2:int, param3:Dictionary)
      {
         var _loc5_:Sprite = null;
         var _loc13_:Sprite = null;
         var _loc9_:Array = null;
         super();
         createFakeContext(param3);
         var _loc14_:Sprite = new Sprite();
         _loc14_.name = "background";
         _loc14_.graphics.clear();
         _loc14_.graphics.beginFill(922908);
         _loc14_.graphics.drawRect(0,0,param1,param2);
         addChild(_loc14_);
         _SafeStr_8477 = new PhotoSplashScreen(this);
         _SafeStr_8477.name = "photoSplashScreen";
         addChild(_SafeStr_8477);
         _loc5_ = new Sprite();
         _loc5_.name = "fileLoadingBar";
         _loc5_.graphics.lineStyle(1,16777215,1,true);
         _loc5_.graphics.beginFill(2500143);
         _loc5_.graphics.drawRect(1,0,400 - 1,0);
         _loc5_.graphics.drawRect(400,1,0,25 - 1);
         _loc5_.graphics.drawRect(1,25,400 - 1,0);
         _loc5_.graphics.drawRect(0,1,0,25 - 1);
         _loc5_.graphics.endFill();
         addChild(_loc5_);
         var _loc10_:String = _localization.getLocalization("client.starting.revolving");
         var _loc4_:String = _localization.getLocalization("client.starting");
         var _loc11_:String = null;
         if(_loc10_ != null)
         {
            _loc9_ = _loc10_.split("/");
            _SafeStr_6675 = randomNumber(0,_loc9_.length - 1);
            _SafeStr_7591 = _loc10_;
            _loc11_ = _loc9_[_SafeStr_6675];
         }
         else
         {
            _loc11_ = _loc4_;
         }
         var _loc6_:TextField = LoaderUI.createTextField(_loc11_,28,16777215,true,false,false,false,"center");
         _loc6_.name = "textField";
         addChild(_loc6_);
         var _loc7_:TextField = LoaderUI.createTextField("0%",14,10066329,true,false,false,false,"center");
         _loc7_.name = "loadingNumberTextField";
         addChild(_loc7_);
         _loc13_ = new Sprite();
         _loc13_.name = "fileBarSprite";
         _loc5_.addChild(_loc13_);
         _loc5_.visible = true;
         var _loc12_:XML = NativeApplication.nativeApplication.applicationDescriptor;
         var _loc8_:Namespace = _loc12_.namespace();
         var _loc16_:String = _loc12_._loc8_::versionNumber;
         var _loc15_:TextField = LoaderUI.createTextField(_loc16_,12,10066329,true,false,false,false,"right");
         _loc15_.name = "versionTextField";
         addChild(_loc15_);
         addEventListener("addedToStage",onAddedToStage);
      }
      
      private function createFakeContext(param1:Dictionary) : void
      {
         _SafeStr_5738 = new FakeContext(param1);
         var _loc3_:XML = <manifest><library /></manifest>;
         var _loc2_:_SafeCls_76 = new AssetLibrary("_assetsTemp@",_loc3_);
         (_SafeStr_5738.assets as AssetLibraryCollection).addAssetLibrary(_loc2_);
         _SafeStr_5128 = createConfiguration(_SafeStr_5738);
         _localization = createLocalization(_SafeStr_5738);
         _localization.loadDefaultEmbedLocalizations(_SafeStr_5128.getProperty("environment.id"));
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
      
      private function onRemovedFromStage(param1:Event) : void
      {
         _SafeCls_51.log("Habbo Loading Screen was removed from stage.");
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         removeEventListener("addedToStage",onAddedToStage);
         stage.addEventListener("resize",onResize);
         positionLoadingScreenDisplayElements();
         _SafeStr_5148 = new Timer(750);
         _SafeStr_5148.addEventListener("timer",onBarProgressEvent);
         _SafeStr_5148.start();
      }
      
      private function onResize(param1:Event) : void
      {
         positionLoadingScreenDisplayElements();
      }
      
      private function onBarProgressEvent(param1:Event) : void
      {
         var _loc4_:Array = null;
         var _loc2_:TextField = null;
         var _loc3_:TextField = null;
         if(_SafeStr_6014 == 100)
         {
            if(_SafeStr_8132)
            {
               _loc4_ = _SafeStr_7591.split("/");
               _loc2_ = getChildByName("textField") as TextField;
               if(_loc2_ != null)
               {
                  removeElement("textField");
                  _loc3_ = LoaderUI.createTextField(_loc4_[_SafeStr_6675],28,16777215,true,false,false,false,"center");
                  _loc3_.x = (width - _loc3_.width) / 2;
                  _loc3_.y = _loc2_.y;
                  _loc3_.name = "textField";
                  addChild(_loc3_);
               }
               _SafeStr_8132 = false;
            }
            _SafeStr_6014 = 0;
         }
         else
         {
            _SafeStr_6014 += Math.min(randomNumber(35,Math.min(randomNumber(45,55))),100 - _SafeStr_6014);
         }
         if(_SafeStr_6014 == 100 && _SafeStr_7591 != null)
         {
            _SafeStr_8132 = true;
            _SafeStr_6675 = (_SafeStr_6675 + 1) % (_SafeStr_7591.split("/").length - 1);
         }
         updateLoadingBarProgression(_SafeStr_6014 / 100);
      }
      
      private function randomNumber(param1:Number, param2:Number) : Number
      {
         return Math.floor(Math.random() * (param2 - param1 + 1)) + param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function removeElement(param1:String) : void
      {
         var _loc2_:DisplayObject = getChildByName(param1);
         if(_loc2_ != null)
         {
            removeChild(_loc2_);
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         removeEventListener("addedToStage",onAddedToStage);
         removeEventListener("removedFromStage",onRemovedFromStage);
         removeElement("photoSplashScreen");
         removeElement("background");
         removeElement("textField");
         removeElement("habboLogo");
         removeElement("fileLoadingBar");
         removeElement("errorTextField");
         removeElement("container");
         if(_SafeStr_5148 != null)
         {
            _SafeStr_5148.stop();
            _SafeStr_5148.removeEventListener("timer",onBarProgressEvent);
            _SafeStr_5148 = null;
         }
         if(_SafeStr_5738)
         {
            _SafeStr_5738.dispose();
            _SafeStr_5738 = null;
         }
         if(_localization)
         {
            _localization.dispose();
            _localization = null;
         }
         if(_SafeStr_5128)
         {
            _SafeStr_5128.dispose();
            _SafeStr_5128 = null;
         }
         if(parent != null)
         {
            parent.removeChild(this);
         }
      }
      
      public function positionLoadingScreenDisplayElements() : void
      {
         var _loc12_:int = 0;
         var _loc15_:int = 0;
         var _loc9_:Stage = this.stage;
         if(_loc9_ != null)
         {
            _loc12_ = _loc9_.stageWidth;
            _loc15_ = _loc9_.stageHeight;
         }
         else
         {
            _loc12_ = this.width;
            _loc15_ = this.height;
         }
         var _loc10_:Sprite = getChildByName("background") as Sprite;
         if(_loc10_ != null)
         {
            _loc10_.x = 0;
            _loc10_.y = 0;
            _loc10_.graphics.clear();
            _loc10_.graphics.beginFill(922908);
            _loc10_.graphics.drawRect(0,0,_loc12_,_loc15_);
         }
         var _loc16_:int = 0;
         var _loc13_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:Sprite = getChildByName("photoSplashScreen") as Sprite;
         if(_loc8_ != null)
         {
            _loc8_.x = (_loc12_ - _loc8_.width) / 2;
            _loc2_ = _loc8_.y + _loc8_.height;
         }
         var _loc6_:TextField = getChildByName("textField") as TextField;
         if(_loc6_ != null)
         {
            _loc6_.x = (_loc12_ - _loc6_.width) / 2;
            if(_loc6_.width > _loc13_)
            {
               _loc13_ = _loc6_.width;
               _loc16_ = _loc6_.x;
            }
         }
         var _loc3_:TextField = getChildByName("versionTextField") as TextField;
         if(_loc3_ != null)
         {
            _loc3_.x = _loc12_ - _loc3_.width;
            _loc3_.y = 0;
         }
         var _loc14_:Sprite = getChildByName("fileLoadingBar") as Sprite;
         if(_loc14_ != null)
         {
            _loc14_.x = (_loc12_ - _loc14_.width) / 2;
            _loc14_.y = _loc2_;
            _loc2_ = _loc14_.y + _loc14_.height;
            if(_loc14_.width > _loc13_)
            {
               _loc13_ = _loc14_.width;
               _loc16_ = _loc14_.x;
            }
         }
         var _loc11_:TextField = getChildByName("loadingNumberTextField") as TextField;
         if(_loc11_ != null)
         {
            _loc11_.x = (_loc12_ - _loc11_.width) / 2;
            if(_loc11_.width > _loc13_)
            {
               _loc13_ = _loc11_.width;
               _loc16_ = _loc11_.x;
            }
         }
         var _loc1_:TextField = getChildByName("errorTextField") as TextField;
         if(_loc1_ != null)
         {
            _loc1_.x = (_loc12_ - _loc1_.width) / 2;
            if(_loc1_.width > _loc13_)
            {
               _loc13_ = _loc1_.width;
               _loc16_ = _loc1_.x;
            }
         }
         _loc2_ = (_loc15_ - _loc2_) / 2;
         _loc2_ -= 10 * 2;
         if(_loc8_ != null)
         {
            _loc8_.y = _loc2_;
            _loc2_ = _loc8_.y + _loc8_.height;
         }
         if(_loc6_ != null)
         {
            _loc6_.y = _loc2_ + 50;
            _loc2_ = _loc6_.y + _loc6_.height + 10;
         }
         if(_loc14_ != null)
         {
            _loc14_.y = _loc2_;
            _loc2_ = _loc14_.y + _loc14_.height + 10 / 2;
         }
         if(_loc11_ != null)
         {
            _loc11_.y = _loc2_;
            _loc2_ = _loc11_.y + _loc11_.height + 10;
         }
         if(_loc1_ != null)
         {
            _loc1_.y = _loc2_;
         }
      }
      
      public function updateLoadingBarProgression(param1:Number) : void
      {
         var _loc8_:Sprite = getChildByName("fileLoadingBar") as Sprite;
         if(_loc8_ == null)
         {
            return;
         }
         var _loc7_:Sprite = _loc8_.getChildByName("fileBarSprite") as Sprite;
         if(_loc7_ == null)
         {
            return;
         }
         _loc7_.x = 2 + 2;
         _loc7_.y = 2 + 2;
         _loc7_.graphics.clear();
         var _loc4_:int = 25 - 2 * 2 - 2 * 2;
         var _loc2_:int = (400 - 2 * 2 - 2 * 2) * param1;
         _loc7_.graphics.beginFill(0);
         _loc7_.graphics.drawRect(-1,-1,400 - 2 * 2,25 - 2 * 2);
         _loc7_.graphics.endFill();
         _loc7_.graphics.beginFill(12241619);
         _loc7_.graphics.drawRect(0,0,_loc2_,_loc4_ / 2);
         _loc7_.graphics.endFill();
         _loc7_.graphics.beginFill(9216429);
         _loc7_.graphics.drawRect(0,_loc4_ / 2,_loc2_,_loc4_ / 2 + 1);
         _loc7_.graphics.endFill();
      }
      
      public function updateLoadingBar(param1:Number) : void
      {
         var _loc2_:TextField = getChildByName("loadingNumberTextField") as TextField;
         if(_loc2_ != null)
         {
            _loc2_.text = Math.round(param1 * 100) + "%";
         }
      }
      
      public function showError(param1:String) : void
      {
         if(_SafeStr_5148 != null)
         {
            _SafeStr_5148.stop();
            _SafeStr_5148.removeEventListener("timer",onBarProgressEvent);
            _SafeStr_5148 = null;
         }
         var _loc2_:TextField = getChildByName("textField") as TextField;
         if(_loc2_ != null)
         {
            _loc2_.htmlText = "${client.loading.failed}";
            if(_loc2_.text == "" || _loc2_.text == "client.loading.failed" || _loc2_.text == "${client.loading.failed}")
            {
               _loc2_.text = "Loading failed";
            }
            _loc2_.width = _loc2_.textWidth + 6;
            _loc2_.height = _loc2_.textHeight + 6;
         }
         var _loc5_:TextField = getChildByName("loadingNumberTextField") as TextField;
         if(_loc5_ != null)
         {
            _loc5_.text = "";
         }
         var _loc3_:TextField = getChildByName("errorTextField") as TextField;
         if(_loc3_ == null)
         {
            _loc3_ = LoaderUI.createTextField("",16,8309486,false,true,false,false,"center");
            _loc3_.name = "errorTextField";
            addChild(_loc3_);
         }
         var _loc4_:int = int(stage != null ? stage.stageWidth : width);
         _loc3_.autoSize = "none";
         _loc3_.multiline = true;
         _loc3_.wordWrap = true;
         _loc3_.width = Math.max(320,Math.min(_loc4_ - 80,760));
         _loc3_.text = param1;
         _loc3_.height = _loc3_.textHeight + 10;
         positionLoadingScreenDisplayElements();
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
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_5148 = "_-Uw"
 * @identifier _SafeStr_5738 = "_-9"
 * @identifier _SafeStr_6014 = "_-M2d"
 * @identifier _SafeStr_6675 = "_-MO"
 * @identifier _SafeStr_7591 = "_-l1u"
 * @identifier _SafeStr_8132 = "_-11R"
 * @identifier _SafeStr_8477 = "_-01o"
 * @identifier _SafeStr_10405 = "_-kg"
 * @identifier _SafeStr_10693 = "_-81t"
 * @identifier _SafeStr_11128 = "_-92Y"
 * @identifier _SafeStr_11622 = "_-J27"
 */
