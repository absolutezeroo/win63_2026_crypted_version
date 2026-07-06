package com.sulake.habbo.quest.rewardtrack.view.prizes
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   
   public class RewardTrackPointIndicatorView implements _SafeCls_47
   {
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _SafeStr_6611:int;
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean;
      
      public function RewardTrackPointIndicatorView(param1:_SafeCls_1828)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
      }
      
      public function initialize(param1:RewardTrack, param2:int) : void
      {
         _SafeStr_4821 = param1;
         _SafeStr_6611 = param2;
         pointsText.text = String(param2);
         refreshAvailability();
      }
      
      public function refreshAvailability() : void
      {
         if(_SafeStr_4821 == null)
         {
            return;
         }
         availableIcon.assetUri = _SafeStr_4821.points >= _SafeStr_6611 ? "reward_track_available_icon" : "reward_track_not_available_icon";
      }
      
      public function clear() : void
      {
         _SafeStr_4821 = null;
         _SafeStr_6611 = 0;
         _window.visible = false;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window.parent != null)
         {
            _SafeCls_1828(_window.parent).removeChild(_window);
         }
         _window.dispose();
         _window = null;
         _SafeStr_4821 = null;
         _SafeStr_6611 = 0;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function get availableIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("available_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get pointsText() : ITextWindow
      {
         return _window.findChildByName("points_txt") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_6611 = "_-Mb"
 */
