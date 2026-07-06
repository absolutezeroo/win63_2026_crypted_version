package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events.PathResetEvent;
   import com.sulake.habbo.utils._SafeCls_2916;
   import flash.events.EventDispatcher;
   
   public class RandomWalkMovingBackgroundObject extends BackgroundObject
   {
      
      private var _SafeStr_8425:int;
      
      private var _SafeStr_8365:int;
      
      private var _SafeStr_9623:Number;
      
      private var _SafeStr_9697:Number;
      
      private var _SafeStr_7052:Number;
      
      private var _SafeStr_7302:Number;
      
      private var _SafeStr_8668:Number;
      
      private var _SafeStr_4902:uint = 0;
      
      private var _SafeStr_6320:Number;
      
      private var _SafeStr_6263:Number;
      
      private var _SafeStr_8555:Number = 0;
      
      private var _SafeStr_8392:Number = 0;
      
      private var _SafeStr_9176:Number = 0;
      
      private var _SafeStr_8982:Number = 0;
      
      private var _SafeStr_8583:uint;
      
      public function RandomWalkMovingBackgroundObject(param1:int, param2:_SafeCls_1828, param3:EventDispatcher, param4:HabboLandingView, param5:String)
      {
         super(param1,param2,param3,param4,param5,false);
         var _loc7_:Array = param5.split(";");
         var _loc6_:String = _loc7_[0];
         _SafeStr_8425 = int(_loc7_[2]);
         _SafeStr_8365 = int(_loc7_[3]);
         _SafeStr_7052 = Number(_loc7_[4]);
         _SafeStr_7302 = Number(_loc7_[5]);
         _SafeStr_9623 = Number(_loc7_[6]);
         _SafeStr_9697 = Number(_loc7_[7]);
         _SafeStr_8668 = int(_loc7_[8]);
         _SafeStr_6320 = _SafeStr_8425;
         _SafeStr_6263 = _SafeStr_8365;
         sprite.assetUri = "${image.library.url}" + _loc6_ + ".png";
      }
      
      override public function update(param1:uint) : void
      {
         super.update(param1);
         if(!sprite)
         {
            return;
         }
         _SafeStr_4902 += param1;
         if(_SafeStr_4902 - _SafeStr_8583 > _SafeStr_8668)
         {
            _SafeStr_9176 = _SafeStr_8555;
            _SafeStr_8982 = _SafeStr_8392;
            _SafeStr_8555 = (Math.random() * 2 - 1) * _SafeStr_9623;
            _SafeStr_8392 = (Math.random() * 2 - 1) * _SafeStr_9697;
            _SafeStr_8583 = _SafeStr_4902;
         }
         var _loc4_:int = window.width;
         var _loc2_:int = window.height;
         var _loc3_:Number = (_SafeStr_4902 - _SafeStr_8583) / _SafeStr_8668;
         _SafeStr_6320 += param1 / 1000 * (_SafeStr_7052 + _SafeCls_2916.lerp(_loc3_,_SafeStr_9176,_SafeStr_8555));
         _SafeStr_6263 += param1 / 1000 * (_SafeStr_7302 + _SafeCls_2916.lerp(_loc3_,_SafeStr_8982,_SafeStr_8392));
         sprite.x = _SafeStr_6320;
         sprite.y = _SafeStr_6263;
         if(_SafeStr_7052 > 0 && sprite.x > _loc4_ || _SafeStr_7052 < 0 && sprite.x + sprite.width < 0 || _SafeStr_7302 > 0 && sprite.y > _loc2_ || _SafeStr_7302 < 0 && sprite.y + sprite.height < 0)
         {
            _SafeStr_6320 = _SafeStr_8425;
            _SafeStr_6263 = _SafeStr_8365;
            events.dispatchEvent(new PathResetEvent("LWMOPRE_MOVING_OBJECT_PATH_RESET",id));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_6263 = "_-W11"
 * @identifier _SafeStr_6320 = "_-CW"
 * @identifier _SafeStr_7052 = "_-e1m"
 * @identifier _SafeStr_7302 = "_-lc"
 * @identifier _SafeStr_8365 = "_-KA"
 * @identifier _SafeStr_8392 = "_-T2a"
 * @identifier _SafeStr_8425 = "_-F2t"
 * @identifier _SafeStr_8555 = "_-De"
 * @identifier _SafeStr_8583 = "_-vh"
 * @identifier _SafeStr_8668 = "_-uX"
 * @identifier _SafeStr_8982 = "_-c1p"
 * @identifier _SafeStr_9176 = "_-Q1L"
 * @identifier _SafeStr_9623 = "_-Z2P"
 * @identifier _SafeStr_9697 = "_-N6"
 */
