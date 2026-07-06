package com.sulake.habbo.friendbar.onBoardingHc
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.friendbar.onBoardingHcSteps.AvatarEditor;
   import com.sulake.habbo.friendbar.onBoardingHcSteps.Background;
   import com.sulake.habbo.friendbar.onBoardingHcSteps.RoomPicker;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import flash.text.TextField;
   import onBoardingHcUi.LoaderUI;
   
   public class OnBoardingHcFlow extends Sprite implements _SafeCls_2378, _SafeCls_47
   {
      
      public static const NEW_USER_FLOW_FINISHED_EVENT:String = "NewUserFlowFinished";
      
      private static const LOGO_AREA_HEIGHT:int = 95;
      
      private static const MAIN_AREA_MARGIN:int = 0;
      
      public static const AVATAR_NAME_CHANGE:int = 0;
      
      public static const NEW_ROOM_SELECT:int = 1;
      
      public static var ubuntu_regular:Class = _SafeCls_4313;
      
      public static var ubuntu_bold:Class = _SafeCls_4311;
      
      public static var ubuntu_italic:Class = _SafeCls_4312;
      
      public static var ubuntu_bold_italic:Class = _SafeCls_4310;
      
      private static const habbo_logo_png:Class = _SafeCls_4453;
      
      private var _background:Background;
      
      private var _avatarEditor:AvatarEditor;
      
      private var _SafeStr_4981:Sprite;
      
      private var _SafeStr_4660:NameChangeDialog;
      
      private var _SafeStr_5074:Sprite;
      
      private var _SafeStr_8043:RoomPicker;
      
      private var _SafeStr_5769:Boolean;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _SafeStr_4829:Sprite;
      
      private var _SafeStr_10191:Boolean;
      
      private var _SafeStr_9782:Boolean;
      
      private var _mainSprite:Sprite;
      
      private var _SafeStr_7589:Sprite;
      
      private var _selectedName:String;
      
      private var _isFemale:Boolean;
      
      private var _SafeStr_5099:TextField;
      
      private var _SafeStr_10454:TextField;
      
      private var _showHcItems:Boolean;
      
      private var _SafeStr_7278:int = 535;
      
      private var _nameAreaWidth:int = 400;
      
      private var _SafeStr_5912:Array = [];
      
      public function OnBoardingHcFlow(param1:_SafeCls_581, param2:_SafeCls_85, param3:_SafeCls_73)
      {
         super();
         _avatarRenderManager = param1;
         _localizationManager = param2;
         _communicationManager = param3;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         if(_background)
         {
            removeChild(_background);
            _background.dispose();
            _background = null;
         }
         if(_avatarEditor)
         {
            _avatarEditor.dispose();
            _avatarEditor = null;
         }
         if(_SafeStr_4660)
         {
            _SafeStr_4660.dispose();
            _SafeStr_4660 = null;
         }
         if(_SafeStr_4981)
         {
            _SafeStr_4981 = null;
         }
         if(_SafeStr_5074 != null)
         {
            _SafeStr_5074 = null;
         }
         if(_mainSprite != null)
         {
            removeChild(_mainSprite);
            _mainSprite = null;
         }
         _avatarRenderManager = null;
         _localizationManager = null;
         _communicationManager = null;
         stage.removeChild(this);
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function init(param1:Array) : void
      {
         _SafeStr_5912 = param1;
         stage.addEventListener("resize",onStageResize);
         _background = new Background();
         addChild(_background);
         _SafeStr_7589 = new Sprite();
         addChild(_SafeStr_7589);
         var _loc2_:Bitmap = new habbo_logo_png();
         _loc2_.x = 40;
         _loc2_.y = 40;
         _SafeStr_7589.addChild(_loc2_);
         _mainSprite = new Sprite();
         addChild(_mainSprite);
         _mainSprite.y = 95;
         _mainSprite.x = 0;
         _avatarEditor = new AvatarEditor(this);
         _avatarEditor.showHcItems(_showHcItems);
         _mainSprite.addChild(_avatarEditor);
         _SafeStr_4981 = new Sprite();
         _SafeStr_4981.x = _SafeStr_7278;
         _SafeStr_4981.y = 95;
         _SafeStr_4981.visible = true;
         _mainSprite.addChild(_SafeStr_4981);
         _SafeStr_5074 = new Sprite();
         _SafeStr_5074.x = 0;
         _SafeStr_5074.y = 95;
         _SafeStr_5074.visible = false;
         _mainSprite.addChild(_SafeStr_5074);
         if(isRoomPickingNeeded)
         {
            _SafeStr_8043 = new RoomPicker(this,_SafeStr_5074);
            _SafeStr_8043.fetchThumbnails();
         }
         if(!_SafeStr_5912)
         {
            dispatchEvent(new Event("NewUserFlowFinished"));
            return;
         }
         if(_SafeStr_5912.indexOf(0) >= 0)
         {
         }
         if(_SafeStr_5912.indexOf(1) >= 0)
         {
         }
         if(_SafeStr_5912.indexOf(0) >= 0)
         {
            startNameChange();
         }
         else
         {
            startRoomPicking();
         }
      }
      
      public function setHcVisibility(param1:Boolean) : void
      {
         _showHcItems = param1;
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
         if(_background != null)
         {
            _background.resize();
         }
         if(_SafeStr_5074)
         {
            _SafeStr_5074.x = 0;
         }
         if(!_SafeStr_5099)
         {
            _SafeStr_5099 = LoaderUI.createTextField("intro",40,16777215,false,true,false,false,"left");
            _SafeStr_5099.x = 185;
            _SafeStr_5099.y = 45;
            _SafeStr_5099.width = 500;
            _SafeStr_5099.multiline = false;
            _SafeStr_5099.thickness = 50;
            _SafeStr_7589.addChild(_SafeStr_5099);
         }
         var _loc1_:int = _mainSprite.width + 20;
         if(stage.stageWidth > _loc1_)
         {
            _loc2_ = (stage.stageWidth - _loc1_) / 2;
            if(_loc2_ < 0)
            {
               _loc2_ = 0;
            }
            _mainSprite.x = _loc2_;
         }
         else
         {
            _mainSprite.x = 0;
         }
         if(_avatarEditor)
         {
            _avatarEditor.x = 0;
            _SafeStr_7278 = _avatarEditor.x + _avatarEditor.width - 125;
         }
         if(_SafeStr_4981)
         {
            _SafeStr_4981.x = _SafeStr_7278;
         }
         _mainSprite.y = 95;
      }
      
      public function getLocalization(param1:String, param2:String = null) : String
      {
         if(!_localizationManager)
         {
            return param2;
         }
         return _localizationManager.getLocalization(param1,param2);
      }
      
      public function getProperty(param1:String, param2:String = null) : String
      {
         if(!_localizationManager)
         {
            return param2;
         }
         var _loc3_:String = _localizationManager.getProperty(param1);
         return _loc3_ ? _loc3_ : param2;
      }
      
      public function showErrorMessage(param1:String) : void
      {
         var _loc3_:TextField = LoaderUI.createTextField(param1,9,16777215,true);
         LoaderUI.addEtching(_loc3_,true);
         var _loc2_:Bitmap = LoaderUI.createBalloon(_loc3_.width + 30,_loc3_.height + 17,-1,true,11411485);
         if(_SafeStr_4829)
         {
            removeChild(_SafeStr_4829);
         }
         _SafeStr_4829 = new Sprite();
         _SafeStr_4829.addChild(_loc2_);
         _SafeStr_4829.addChild(_loc3_);
         _loc3_.x = 15;
         _loc3_.y = 14;
         _mainSprite.addChild(_SafeStr_4829);
         _SafeStr_4829.x = 766;
         _SafeStr_4829.y = 577;
         _SafeStr_4829.filters = [new GlowFilter(0,0.24,6,6)];
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
      
      public function get selectedName() : String
      {
         return _selectedName;
      }
      
      public function get isFemale() : Boolean
      {
         return _isFemale;
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _communicationManager;
      }
      
      public function editorFinished() : void
      {
         if(isRoomPickingNeeded)
         {
            startRoomPicking();
         }
         else
         {
            dispatchEvent(new Event("NewUserFlowFinished"));
         }
      }
      
      public function setHcMembership(param1:Boolean) : void
      {
         _SafeStr_10191 = param1;
      }
      
      public function submitName() : void
      {
         if(_SafeStr_4660 != null && _SafeStr_4981.visible)
         {
            _SafeStr_4660.submitName();
         }
         else
         {
            nameChangeCompleted();
            editorFinished();
         }
      }
      
      private function startNameChange() : void
      {
         if(!_SafeStr_4660)
         {
            _SafeStr_4660 = new HitchNameChangeDialog(this,_SafeStr_4981,getNameAreaWidth());
         }
         if(_SafeStr_5074)
         {
            _SafeStr_5074.visible = false;
         }
         _SafeStr_4981.visible = true;
         _SafeStr_4981.x = _SafeStr_7278;
         _SafeStr_4660.preSelectedGender = _avatarEditor.gender;
         layoutMainElements();
         showChooseStyleHeader();
      }
      
      public function setNameGender(param1:String, param2:Boolean) : void
      {
         _selectedName = param1;
         _isFemale = param2;
      }
      
      public function setIsFemale(param1:Boolean) : void
      {
         _isFemale = param1;
      }
      
      public function nameChangeCompleted(param1:Boolean = true) : void
      {
         _SafeStr_9782 = param1;
         _avatarEditor.nameChangeCompleted(param1);
      }
      
      public function showHideButtons(param1:Boolean) : void
      {
         _avatarEditor.showHideButtons(param1);
      }
      
      private function get isRoomPickingNeeded() : Boolean
      {
         return _SafeStr_5912.indexOf(1) >= 0;
      }
      
      private function startRoomPicking() : void
      {
         if(_SafeStr_8043 == null)
         {
            return;
         }
         _avatarEditor.visible = false;
         _avatarEditor.showHideGrid(false);
         _SafeStr_4981.visible = false;
         _SafeStr_5074.visible = true;
         _SafeStr_8043.init();
         layoutMainElements();
         showPickRoomHeader();
      }
      
      public function showPickRoomHeader() : void
      {
         if(_SafeStr_5099)
         {
            _SafeStr_5099.width = 650;
            _SafeStr_5099.htmlText = getLocalization("onboarding.choose.your.room","Choose your room");
         }
      }
      
      public function showChooseStyleHeader() : void
      {
         if(_SafeStr_5099)
         {
            _SafeStr_5099.width = 650;
            _SafeStr_5099.htmlText = getLocalization("onboarding.choose.your.style","My looks");
         }
      }
      
      public function roomPickingCompleted() : void
      {
         dispatchEvent(new Event("NewUserFlowFinished"));
      }
      
      public function get debugText() : TextField
      {
         return null;
      }
      
      public function getNameAreaX() : int
      {
         return _SafeStr_7278;
      }
      
      public function getNameAreaWidth() : int
      {
         return _nameAreaWidth;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_2378 = "_-b1o"
 * @identifier _SafeCls_4310 = "Ubuntu-BI_ttf$dee83e4ee32715b0100f06fb5f3127b0729886868"
 * @identifier _SafeCls_4311 = "Ubuntu-B_ttf$46dd23dd0c1df461858ee941120f2caf-870835116"
 * @identifier _SafeCls_4312 = "Ubuntu-I_ttf$35d042249181425f9420c25290a012f1-859465193"
 * @identifier _SafeCls_4313 = "Ubuntu-R_ttf$d498eab37d5af500503735f3e4dee2a1-809157579"
 * @identifier _SafeCls_4453 = "logo_new_png$137a5205755d9cd0d7f4988031b908c6-1248833554"
 * @identifier _SafeStr_4660 = "_-g"
 * @identifier _SafeStr_4829 = "_-v1t"
 * @identifier _SafeStr_4981 = "_-z1O"
 * @identifier _SafeStr_5074 = "_-A2Q"
 * @identifier _SafeStr_5099 = "_-x1U"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5912 = "_-ul"
 * @identifier _SafeStr_7278 = "_-xM"
 * @identifier _SafeStr_7589 = "_-71N"
 * @identifier _SafeStr_8043 = "_-V22"
 * @identifier _SafeStr_9782 = "_-rX"
 * @identifier _SafeStr_10191 = "_-W2C"
 * @identifier _SafeStr_10454 = "_-o12"
 */
