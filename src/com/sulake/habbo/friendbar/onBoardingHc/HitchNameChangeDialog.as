package com.sulake.habbo.friendbar.onBoardingHc
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import onBoardingHcUi.LoaderUI;
   import onBoardingHcUi.NineSplitSprite;
   import onBoardingHcUi.WaitIndicator;
   
   public class HitchNameChangeDialog extends NameChangeDialog
   {
      
      private var icon_name_ok_png:Class = icon_name_ok_png$4810eaa7a5f28196d5b5115dac37375f2110260012;
      
      private var icon_name_alert_png:Class = icon_name_alert_png$975ff998bb5db66241101f3ffcea55c749237474;
      
      public function HitchNameChangeDialog(param1:_SafeCls_2378, param2:Sprite, param3:int)
      {
         super(param1,param2,param3);
      }
      
      override protected function init() : void
      {
         _style = 2;
         _SafeStr_4660 = LoaderUI.createFrame("","",new Rectangle(-_dialogWidth / 2,0,_dialogWidth,1),_style);
         _container.addChild(_SafeStr_4660);
         var _loc1_:int = _dialogWidth - 12;
         var _loc2_:Sprite = new Sprite();
         _SafeStr_4786 = NineSplitSprite.INPUT_FIELD_HITCH.render(330,31);
         _loc2_.addChild(_SafeStr_4786);
         _SafeStr_4660.addChild(_loc2_);
         _loc2_.x = 0;
         var _loc3_:TextField = LoaderUI.createTextField(_context.getLocalization("onboarding.characters.tip","TIP: There are tons of Habbos created every day"),18,8309486,false,true,false,false);
         _loc3_.width = 330 - 32;
         var _loc6_:TextField = LoaderUI.createTextField(_context.getLocalization("onboarding.creative.tip","be creative! You can also use these special characters"),18,8309486,false,true,false,false);
         _loc6_.width = 330 - 32;
         _SafeStr_4806 = new Sprite();
         var _loc9_:Bitmap = LoaderUI.createBalloon(295,230,45,false,995918,"down");
         _loc9_.y = 90;
         _SafeStr_4806.addChild(_loc9_);
         _SafeStr_4806.addChild(_loc3_);
         _SafeStr_4806.addChild(_loc6_);
         _loc3_.x = 16;
         _loc3_.y = _loc9_.y + (_loc9_.height - (_loc3_.height + _loc6_.height)) / 2;
         _loc3_.width = 250;
         _SafeStr_4806.visible = false;
         _loc6_.x = 16;
         _loc6_.y = _loc3_.y + _loc3_.height + 20;
         _loc6_.width = 250;
         _SafeStr_4660.addChild(_SafeStr_4806);
         _SafeStr_4806.x = 0;
         _inputDefaultString = _context.getLocalization("name","Enter name here");
         _SafeStr_4562 = LoaderUI.createTextField(_inputDefaultString,18,6710886,true,false,true,false);
         _SafeStr_4660.addChild(_SafeStr_4562);
         _SafeStr_4562.x = _loc2_.x + 16;
         _SafeStr_4562.y = _loc2_.y + int((_loc2_.height - _SafeStr_4562.height) / 2);
         _SafeStr_4562.width = _loc2_.width - 30;
         _SafeStr_4562.addEventListener("click",onInputClicked);
         _SafeStr_4562.addEventListener("change",onInputChange);
         _SafeStr_4920 = new icon_name_ok_png();
         _SafeStr_4660.addChild(_SafeStr_4920);
         _SafeStr_4920.y = _loc2_.y + int((_loc2_.height - _SafeStr_4920.height) / 2);
         _SafeStr_4920.x = _loc2_.x + _loc2_.width - _SafeStr_4920.width - 7;
         _SafeStr_5499 = new icon_name_alert_png();
         _SafeStr_4660.addChild(_SafeStr_5499);
         _SafeStr_5499.x = _SafeStr_4920.x;
         _SafeStr_5499.y = _SafeStr_4920.y;
         nameIsCorrect = false;
         _SafeStr_4820 = new WaitIndicator(_style);
         _SafeStr_4660.addChild(_SafeStr_4820);
         _SafeStr_4820.y = _loc2_.y + int(_loc2_.height / 2) + 2;
         _SafeStr_4820.x = _loc2_.x + _loc2_.width - int(_SafeStr_4920.width / 2) - 7;
         _SafeStr_4820.visible = false;
         _loc2_.addEventListener("click",onInputBackgroundClicked);
         _SafeStr_4660.y = -50;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2378 = "_-b1o"
 * @identifier _SafeStr_4562 = "_-RV"
 * @identifier _SafeStr_4660 = "_-g"
 * @identifier _SafeStr_4786 = "_-f14"
 * @identifier _SafeStr_4806 = "_-G2s"
 * @identifier _SafeStr_4820 = "_-Q3"
 * @identifier _SafeStr_4920 = "_-12j"
 * @identifier _SafeStr_5499 = "_-DV"
 */
