package com.sulake.habbo.friendbar.view.utils
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window.components._SafeCls_2133;
   import flash.events.TimerEvent;
   
   public class FriendListIcon extends Icon
   {
      
      private static const _SafeStr_10712:int = 200;
      
      private static const NOTIFY_DELAY:int = 500;
      
      private var _assets:_SafeCls_76;
      
      public function FriendListIcon(param1:_SafeCls_76, param2:_SafeCls_2133)
      {
         super();
         _assets = param1;
         alignment = 1 | 8;
         image = param1.getAssetByName("icon_friendlist_png") as BitmapDataAsset;
         canvas = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _assets = null;
            super.dispose();
         }
      }
      
      override public function notify(param1:Boolean) : void
      {
         super.notify(param1);
         enable(param1);
         toggleTimer(param1 || _hover,_hover ? 200 : 500);
         if(!_SafeStr_6228 && !_hover)
         {
            image = _assets.getAssetByName("icon_friendlist_png") as BitmapDataAsset;
         }
      }
      
      override public function hover(param1:Boolean) : void
      {
         super.hover(param1);
         toggleTimer(param1 || _SafeStr_6228,_hover ? 200 : 500);
         if(!_SafeStr_6228 && !_hover)
         {
            image = _assets.getAssetByName("icon_friendlist_png") as BitmapDataAsset;
         }
      }
      
      override public function enable(param1:Boolean) : void
      {
         canvas.blend = disabled ? 0.5 : 1;
      }
      
      override protected function onTimerEvent(param1:TimerEvent) : void
      {
         if(_hover)
         {
            _frame = ++_frame % 4;
            image = _assets.getAssetByName("icon_friendlist_hover_" + _frame + "_png") as BitmapDataAsset;
         }
         else if(_SafeStr_6228)
         {
            _frame = ++_frame % 2;
            image = _assets.getAssetByName("icon_friendlist_notify_" + _frame + "_png") as BitmapDataAsset;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_6228 = "_-E1C"
 * @identifier _SafeStr_10712 = "_-I2x"
 */
