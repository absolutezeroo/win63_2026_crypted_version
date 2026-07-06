package com.sulake.habbo.groups.badge_leaderboard
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   
   public class BadgeLeaderboardEntryView implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_9630:Boolean;
      
      private var _rankTextName:String;
      
      private var _window:_SafeCls_1828;
      
      public function BadgeLeaderboardEntryView(param1:_SafeCls_1828, param2:Boolean = true, param3:String = "rank_number")
      {
         super();
         _SafeStr_9630 = param2;
         _rankTextName = param3;
         _window = param1;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_9630)
         {
            _window.dispose();
         }
         _window = null;
         _rankTextName = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get evenBackground() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("entry_bg_even") as IStaticBitmapWrapperWindow;
      }
      
      public function get unevenBackground() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("entry_bg_uneven") as IStaticBitmapWrapperWindow;
      }
      
      public function get rankText() : ITextWindow
      {
         return _window.findChildByName(_rankTextName) as ITextWindow;
      }
      
      public function get rankBorder() : _SafeCls_2254
      {
         return _window.findChildByName("rank_border") as _SafeCls_2254;
      }
      
      public function get profileRegion() : IRegionWindow
      {
         return _window.findChildByName("region_profile") as IRegionWindow;
      }
      
      public function get profileCanvas() : _SafeCls_2133
      {
         return _window.findChildByName("canvas") as _SafeCls_2133;
      }
      
      public function get usernameText() : ITextWindow
      {
         return _window.findChildByName("username_txt") as ITextWindow;
      }
      
      public function get scoreText() : ITextWindow
      {
         return _window.findChildByName("score_txt") as ITextWindow;
      }
      
      public function get rankTypeImage() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("rank_type_img") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_9630 = "_-X1R"
 */
