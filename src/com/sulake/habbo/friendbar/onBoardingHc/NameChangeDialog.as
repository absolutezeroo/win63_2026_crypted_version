package com.sulake.habbo.friendbar.onBoardingHc
{
   import _SafePkg_1869._SafeCls_3035;
   import _SafePkg_1869._SafeCls_1868;
   import _SafePkg_2781._SafeCls_3401;
   import _SafePkg_2781._SafeCls_3569;
   import _SafePkg_1759._SafeCls_3600;
   import _SafePkg_1759._SafeCls_2167;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.filters.GlowFilter;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.utils.Timer;
   import onBoardingHcUi.Button;
   import onBoardingHcUi.Dimmer;
   import onBoardingHcUi.LoaderUI;
   import onBoardingHcUi.NineSplitSprite;
   import onBoardingHcUi.WaitIndicator;
   
   public class NameChangeDialog implements _SafeCls_47
   {
      
      private static const IDLE_TIME_MS:int = 500;
      
      private var input_error_alert_hitch_png:Class = input_error_alert_hitch_png$368614a70d65614915ce9bf45d1b5ed8963999461;
      
      protected var _style:int = 1;
      
      private var _disposed:Boolean;
      
      protected var _context:_SafeCls_2378;
      
      private var _SafeStr_9782:Boolean;
      
      protected var _SafeStr_4660:Sprite;
      
      private var _dimmer:Dimmer;
      
      protected var _SafeStr_4562:TextField;
      
      protected var _submitButton:Button;
      
      protected var _skipButton:Button;
      
      private var _SafeStr_4829:Sprite;
      
      protected var _SafeStr_4920:Bitmap;
      
      protected var _SafeStr_5499:Bitmap;
      
      private var _inputClickedAlready:Boolean;
      
      protected var _SafeStr_4786:Bitmap;
      
      private var _SafeStr_5177:Timer;
      
      protected var _SafeStr_4820:WaitIndicator;
      
      protected var _container:Sprite;
      
      private var _SafeStr_10209:String;
      
      protected var _inputDefaultString:String;
      
      protected var _SafeStr_4806:Sprite;
      
      protected var _dialogWidth:int;
      
      private var _SafeStr_9415:IMessageEvent;
      
      private var _SafeStr_8883:IMessageEvent;
      
      public function NameChangeDialog(param1:_SafeCls_2378, param2:Sprite, param3:int)
      {
         super();
         _context = param1;
         _container = param2;
         _dialogWidth = param3;
         init();
         _SafeStr_9415 = param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2167(onChangeUserNameResult));
         _SafeStr_8883 = param1.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3600(onCheckUserNameResult));
         _SafeStr_5177 = new Timer(500,1);
         _SafeStr_5177.addEventListener("timer",onIdleTimer);
      }
      
      private function onChangeUserNameResult(param1:_SafeCls_2167) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1868 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         claimNameResponse(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
      }
      
      private function onCheckUserNameResult(param1:_SafeCls_3600) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3035 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         checkNameResponse(_loc2_.resultCode,_loc2_.name,_loc2_.nameSuggestions);
      }
      
      protected function init() : void
      {
         var _loc5_:Bitmap = null;
         _SafeStr_4660 = LoaderUI.createFrame(_context.getLocalization("rename.title","Pick a name for your character"),"",new Rectangle(-_dialogWidth / 2,0,_dialogWidth,1),_style);
         var _loc3_:int = _dialogWidth - 23 * 2;
         var _loc1_:int = _dialogWidth - 12;
         _SafeStr_4660.x = 5;
         var _loc6_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.subtitle","You are a unique and beautiful snowflake."),20,0,true,false,false,false);
         _loc6_.x = 23;
         LoaderUI.addEtching(_loc6_);
         var _loc8_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.description","In Habbo, we all sign in using a unique name, so go ahead and enter yours. There\'s no need to use your real one - stage names are perfectly ok."),12,0,false,true,false,false);
         _SafeStr_4660.addChild(_loc8_);
         _loc8_.x = 23;
         _loc8_.width = _loc3_;
         LoaderUI.addEtching(_loc8_);
         var _loc2_:Sprite = new Sprite();
         _SafeStr_4786 = NineSplitSprite.INPUT_FIELD.render(_loc3_,50);
         _loc2_.addChild(_SafeStr_4786);
         _SafeStr_4660.addChild(_loc2_);
         _loc2_.x = 23;
         var _loc7_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.accepted","WE ACCEPT LETTERS AND NUMBERS. NOT VISA OR MASTERCARD."),9,4342338,true,false,false,false);
         _SafeStr_4660.addChild(_loc7_);
         _loc7_.x = 23 + 5;
         LoaderUI.addEtching(_loc7_);
         var _loc11_:TextField = LoaderUI.createTextField(_context.getLocalization("rename.warning","Once you\'ve selected a name for your character, you can\'t change it anymore, so please pay a bit of attention to your selection."),16,4342338,false,true,false,false);
         _loc11_.width = _loc3_ - 66;
         LoaderUI.addEtching(_loc11_);
         _loc5_ = NineSplitSprite.BORDER_SUNK.render(_loc3_,_loc11_.height + 24);
         _SafeStr_4806 = new Sprite();
         if(_loc5_)
         {
            _SafeStr_4806.addChild(_loc5_);
         }
         _SafeStr_4806.addChild(_loc11_);
         _loc11_.x = 50;
         _loc11_.y = 12;
         _SafeStr_4660.addChild(_SafeStr_4806);
         _SafeStr_4806.x = 23;
         _inputDefaultString = _context.getLocalization("name","Click here to type a name");
         _SafeStr_4562 = LoaderUI.createTextField(_inputDefaultString,14,8947848,true,false,true,false);
         _SafeStr_4660.addChild(_SafeStr_4562);
         _SafeStr_4562.x = _loc2_.x + 16;
         _SafeStr_4562.y = _loc2_.y + int((_loc2_.height - _SafeStr_4562.height) / 2);
         _SafeStr_4562.width = _loc2_.width - 30;
         _SafeStr_4562.addEventListener("click",onInputClicked);
         _SafeStr_4562.addEventListener("change",onInputChange);
         _SafeStr_4820 = new WaitIndicator(_style);
         _SafeStr_4660.addChild(_SafeStr_4820);
         _SafeStr_4820.y = _loc2_.y + int(_loc2_.height / 2);
         _SafeStr_4820.x = _loc2_.x + _loc2_.width - int(_SafeStr_4920.width / 2) - 15;
         _SafeStr_4820.visible = false;
         _loc2_.addEventListener("click",onInputBackgroundClicked);
         LoaderUI.resizeFrame(_SafeStr_4660,_dialogWidth,-50);
         _SafeStr_4660.y = -(int(-50 / 2));
         _dimmer = new Dimmer();
         _container.addChild(_SafeStr_4660);
      }
      
      private function onIdleTimer(param1:TimerEvent) : void
      {
         checkName(_SafeStr_4562.text);
      }
      
      public function setNameClaimed(param1:Boolean) : void
      {
         _SafeStr_9782 = param1;
      }
      
      protected function onInputChange(param1:Event) : void
      {
         if(_SafeStr_5177 != null)
         {
            _SafeStr_5177.reset();
            _SafeStr_5177.start();
         }
         removeIndicators();
      }
      
      protected function onInputBackgroundClicked(param1:MouseEvent) : void
      {
         _context.stage.focus = _SafeStr_4562;
         onInputClicked(null);
      }
      
      protected function onInputClicked(param1:Event) : void
      {
         if(_inputClickedAlready)
         {
            return;
         }
         _inputClickedAlready = true;
         _SafeStr_4562.text = "";
         _SafeStr_4562.textColor = _style == 2 ? 6710886 : 0;
         _SafeStr_4562.removeEventListener("click",onInputClicked);
         onInputChange(null);
      }
      
      public function submitName() : void
      {
         claimName(_SafeStr_4562.text);
      }
      
      private function get nameChanged() : Boolean
      {
         return _SafeStr_4562 != null && _SafeStr_4562.text != _context.getLocalization("name",_inputDefaultString);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _context.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_9415);
         _context.communicationManager.removeHabboConnectionMessageEvent(_SafeStr_8883);
         if(_dimmer)
         {
            _container.removeChild(_dimmer);
         }
         if(_SafeStr_4660)
         {
            _container.removeChild(_SafeStr_4660);
         }
         if(_SafeStr_4820 != null)
         {
            _SafeStr_4820.dispose();
            _SafeStr_4820 = null;
         }
         _dimmer = null;
         _SafeStr_4562 = null;
         _submitButton = null;
         _skipButton = null;
         _SafeStr_4829 = null;
         _SafeStr_4920 = null;
         _SafeStr_4786 = null;
         _SafeStr_4660 = null;
         _context = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function claimNameResponse(param1:int, param2:Object, param3:Array) : void
      {
         nameIsCorrect = false;
         switch(param1)
         {
            case _SafeCls_2167._SafeStr_6694:
               nameIsCorrect = true;
               _context.nameChangeCompleted();
               _context.editorFinished();
               break;
            case _SafeCls_2167._SafeStr_7798:
               showErrorMessage(_context.getLocalization("rename.error.too_long","OOPS! YOUR NAME\'S TOO LONG TO REMEMBER"));
               break;
            case _SafeCls_2167._SafeStr_8254:
               showErrorMessage(_context.getLocalization("rename.error.too_short","OOPS! YOUR NAME\'S TOO SHORT TO PRONOUNCE."));
               break;
            case _SafeCls_2167._SafeStr_7846:
               showErrorMessage(_context.getLocalization("rename.error.words","OOPS! THINK HARDER - THAT\'S NOT A VERY NICE NAME."));
               break;
            case _SafeCls_2167._SafeStr_7868:
            case _SafeCls_2167._SafeStr_7051:
               showErrorMessage(_context.getLocalization("rename.error.taken","OOPS! SOMEONE\'S ALREADY USING THAT NAME."));
         }
      }
      
      public function claimNameFailed(param1:String) : void
      {
      }
      
      private function claimName(param1:String) : void
      {
         if(_SafeStr_9782)
         {
            _context.nameChangeCompleted();
         }
         _context.communicationManager.connection.send(new _SafeCls_3401(param1));
         _context.nameChangeCompleted();
      }
      
      public function checkNameResponse(param1:int, param2:String, param3:Array) : void
      {
         if(_SafeStr_4562 == null || _SafeStr_4562.text != param2)
         {
            return;
         }
         if(_SafeStr_4820 != null)
         {
            _SafeStr_4820.visible = false;
         }
         nameIsCorrect = false;
         switch(param1)
         {
            case _SafeCls_2167._SafeStr_6694:
               nameIsCorrect = true;
               break;
            case _SafeCls_2167._SafeStr_7798:
               showErrorMessage(_context.getLocalization("rename.error.too_long","OOPS! YOUR NAME\'S TOO LONG TO REMEMBER"));
               break;
            case _SafeCls_2167._SafeStr_8254:
               showErrorMessage(_context.getLocalization("rename.error.too_short","OOPS! YOUR NAME\'S TOO SHORT TO PRONOUNCE."));
               break;
            case _SafeCls_2167._SafeStr_7846:
               showErrorMessage(_context.getLocalization("rename.error.words","OOPS! THINK HARDER - THAT\'S NOT A VERY NICE NAME."));
               break;
            case _SafeCls_2167._SafeStr_7868:
            case _SafeCls_2167._SafeStr_7051:
               showErrorMessage(_context.getLocalization("rename.error.taken","OOPS! SOMEONE\'S ALREADY USING THAT NAME."));
         }
         if(_SafeStr_4806 != null)
         {
            _SafeStr_4806.visible = !nameIsCorrect;
            _context.showHideButtons(nameIsCorrect);
         }
      }
      
      public function checkNameFailed(param1:String) : void
      {
      }
      
      private function checkName(param1:String) : void
      {
         if(!param1 || param1.length == 0)
         {
            return;
         }
         _context.communicationManager.connection.send(new _SafeCls_3569(param1));
         if(_SafeStr_4820 != null)
         {
            _SafeStr_4820.visible = true;
         }
      }
      
      protected function get nameIsCorrect() : Boolean
      {
         return _SafeStr_4920 != null && _SafeStr_4920.visible;
      }
      
      protected function set nameIsCorrect(param1:Boolean) : void
      {
         param1 = true;
         if(_SafeStr_4920 != null)
         {
            _SafeStr_4920.visible = param1;
         }
         if(_SafeStr_5499 != null)
         {
            _SafeStr_5499.visible = !param1;
         }
         if(_submitButton != null)
         {
            _submitButton.active = true;
            if(_style == 2)
            {
               _submitButton.visible = true;
               _submitButton.active = nameChanged ? param1 : true;
            }
            else
            {
               _submitButton.visible = param1 && nameChanged;
            }
         }
         if(_skipButton != null)
         {
            if(_style == 2)
            {
               _skipButton.visible = nameChanged;
            }
         }
      }
      
      private function showErrorMessage(param1:String) : void
      {
         var _loc5_:TextField = null;
         var _loc4_:Bitmap = null;
         var _loc2_:Shape = null;
         var _loc3_:int = _SafeStr_4786.width;
         var _loc6_:int = _SafeStr_4786.height;
         _SafeStr_4786.bitmapData = _style == 2 ? NineSplitSprite.INPUT_ERROR_HITCH.render(_loc3_,_loc6_).bitmapData : NineSplitSprite.INPUT_ERROR.render(_loc3_,_loc6_).bitmapData;
         removeIndicators();
         if(_SafeStr_5499 != null)
         {
            _SafeStr_5499.visible = true;
         }
         if(_style == 1)
         {
            _loc5_ = LoaderUI.createTextField(param1,9,16777215,true);
            _loc4_ = LoaderUI.createBalloon(_loc5_.width + 30,_loc5_.height + 17,-1,true,11411485);
            _SafeStr_4829 = new Sprite();
            _SafeStr_4829.addChild(_loc4_);
            _SafeStr_4829.addChild(_loc5_);
            _loc5_.x = 15;
            _loc5_.y = 14;
         }
         else
         {
            _loc5_ = LoaderUI.createTextField(param1,10,16777215);
            _loc2_ = LoaderUI.createScale9GridShapeFromImage(Bitmap(new input_error_alert_hitch_png()).bitmapData,new Rectangle(3,3,5,5));
            _loc3_ = _SafeStr_4786.width;
            if(_loc5_.width > _loc3_)
            {
               _loc3_ = _loc5_.width + 20;
            }
            _loc2_.width = _loc3_;
            _loc2_.height = _SafeStr_4786.height - 11;
            _SafeStr_4829 = new Sprite();
            _SafeStr_4829.addChild(_loc2_);
            _SafeStr_4829.addChild(_loc5_);
            _loc5_.x = 16;
            _loc5_.y = int((_loc2_.height - _loc5_.height) / 2);
         }
         _SafeStr_4660.addChild(_SafeStr_4829);
         if(_style == 1)
         {
            _SafeStr_4829.x = int((_SafeStr_4660.width - _SafeStr_4829.width) / 2);
            _SafeStr_4829.y = _SafeStr_4786.parent.y + _SafeStr_4786.height;
            _SafeStr_4829.filters = [new GlowFilter(0,0.24,6,6)];
         }
         else
         {
            _SafeStr_4829.x = _SafeStr_4786.parent.x;
            _SafeStr_4829.y = _SafeStr_4786.parent.y + _SafeStr_4786.height + 4;
         }
      }
      
      private function removeIndicators() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_SafeStr_4829 != null && _SafeStr_4660.contains(_SafeStr_4829))
         {
            _loc1_ = _SafeStr_4786.width;
            _loc2_ = _SafeStr_4786.height;
            _SafeStr_4786.bitmapData = _style == 2 ? NineSplitSprite.INPUT_CORRECTED_HITCH.render(_loc1_,_loc2_).bitmapData : NineSplitSprite.INPUT_CORRECTED.render(_loc1_,_loc2_).bitmapData;
            _SafeStr_4660.removeChild(_SafeStr_4829);
         }
         _SafeStr_4920.visible = false;
         if(_SafeStr_5499 != null)
         {
            _SafeStr_5499.visible = false;
         }
      }
      
      public function set preSelectedGender(param1:String) : void
      {
         _SafeStr_10209 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1868 = "_-J1D"
 * @identifier _SafeCls_2167 = "_-R2Q"
 * @identifier _SafeCls_2378 = "_-b1o"
 * @identifier _SafeCls_3035 = "_-H1K"
 * @identifier _SafeCls_3401 = "_-C1O"
 * @identifier _SafeCls_3569 = "_-h1P"
 * @identifier _SafeCls_3600 = "_-K2s"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafePkg_2781 = "_-I13"
 * @identifier _SafeStr_4562 = "_-RV"
 * @identifier _SafeStr_4660 = "_-g"
 * @identifier _SafeStr_4786 = "_-f14"
 * @identifier _SafeStr_4806 = "_-G2s"
 * @identifier _SafeStr_4820 = "_-Q3"
 * @identifier _SafeStr_4829 = "_-v1t"
 * @identifier _SafeStr_4920 = "_-12j"
 * @identifier _SafeStr_5177 = "_-M2f"
 * @identifier _SafeStr_5499 = "_-DV"
 * @identifier _SafeStr_6694 = "_-J1p"
 * @identifier _SafeStr_7051 = "_-r1v"
 * @identifier _SafeStr_7798 = "_-K18"
 * @identifier _SafeStr_7846 = "_-FN"
 * @identifier _SafeStr_7868 = "_-a4"
 * @identifier _SafeStr_8254 = "_-V1Y"
 * @identifier _SafeStr_8883 = "_-O1H"
 * @identifier _SafeStr_9415 = "_-bN"
 * @identifier _SafeStr_9782 = "_-rX"
 * @identifier _SafeStr_10209 = "_-eK"
 */
