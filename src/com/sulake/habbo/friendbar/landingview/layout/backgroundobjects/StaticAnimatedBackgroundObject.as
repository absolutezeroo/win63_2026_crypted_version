package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.layout.backgroundobjects.events.PathResetEvent;
   import flash.events.EventDispatcher;
   
   public class StaticAnimatedBackgroundObject extends BackgroundObject
   {
      
      private var _SafeStr_7231:uint = 0;
      
      private var _imageBaseUri:String;
      
      private var _SafeStr_5360:int;
      
      private var _fps:int;
      
      private var _SafeStr_6320:int;
      
      private var _SafeStr_6263:int;
      
      private var _SafeStr_8715:Array;
      
      private var _SafeStr_9627:uint = 0;
      
      public function StaticAnimatedBackgroundObject(param1:int, param2:_SafeCls_1828, param3:EventDispatcher, param4:HabboLandingView, param5:String)
      {
         super(param1,param2,param3,param4,param5);
         var _loc6_:Array = param5.split(";");
         _imageBaseUri = "${image.library.url}reception/" + _loc6_[0];
         _SafeStr_5360 = int(_loc6_[2]);
         _fps = int(_loc6_[3]);
         _SafeStr_6320 = int(_loc6_[4]);
         _SafeStr_6263 = int(_loc6_[5]);
         _SafeStr_8715 = String(_loc6_[6]).split(",");
         param3.addEventListener("LWMOPRE_MOVING_OBJECT_PATH_RESET",onPathResetEvent);
         sprite.x = _SafeStr_6320;
         sprite.y = _SafeStr_6263;
      }
      
      override public function dispose() : void
      {
         events.removeEventListener("LWMOPRE_MOVING_OBJECT_PATH_RESET",onPathResetEvent);
         super.dispose();
      }
      
      override public function update(param1:uint) : void
      {
         super.update(param1);
         var _loc4_:int = 1000 / _fps;
         var _loc2_:uint = _SafeStr_7231 - _SafeStr_9627;
         var _loc3_:int = _SafeStr_5360 - 1;
         if(_SafeStr_8715.length > 0)
         {
            if(_loc2_ < _SafeStr_5360 * _loc4_)
            {
               _loc3_ = _loc2_ / _loc4_;
            }
         }
         else
         {
            _loc3_ = _SafeStr_7231 % _loc4_;
         }
         sprite.assetUri = _imageBaseUri + (_loc3_ + 1) + ".png";
         _SafeStr_7231 += param1;
      }
      
      private function onPathResetEvent(param1:PathResetEvent) : void
      {
         if(_SafeStr_8715.indexOf(param1.objectId.toString()) != -1)
         {
            _SafeStr_9627 = _SafeStr_7231;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_5360 = "_-lb"
 * @identifier _SafeStr_6263 = "_-W11"
 * @identifier _SafeStr_6320 = "_-CW"
 * @identifier _SafeStr_7231 = "_-R27"
 * @identifier _SafeStr_8715 = "_-zh"
 * @identifier _SafeStr_9627 = "_-tI"
 */
