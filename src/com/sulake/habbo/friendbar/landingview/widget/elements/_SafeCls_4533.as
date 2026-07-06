package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.ILayoutNameProvider;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements._SafeCls_4505;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2433;
   
   public class _SafeCls_4533 implements IElementHandler, _SafeCls_47, _SafeCls_4505, ILayoutNameProvider
   {
      
      private var _landingView:HabboLandingView;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_8520:Boolean;
      
      private var _timeRemainingKey:String;
      
      private var _expiredKey:String;
      
      public function _SafeCls_4533()
      {
         super();
      }
      
      public function get layoutName() : String
      {
         return "element_timer";
      }
      
      public function isFloating(param1:Boolean) : Boolean
      {
         return _SafeStr_8520;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _window = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function refresh() : void
      {
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         _landingView = param1;
         _window = _SafeCls_1828(param2);
         _SafeStr_8520 = param3[1] == "true";
         _timeRemainingKey = param3[4];
         _expiredKey = param3[5];
         setCaption(null);
         if(_SafeStr_8520)
         {
            _window.x = int(param3[2]);
            _window.y = int(param3[3]);
         }
      }
      
      protected function setTimer(param1:int) : void
      {
         var _loc2_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName("countdown_widget"));
         _loc2_.visible = param1 > 0;
         var _loc3_:_SafeCls_2433 = _SafeCls_2433(_loc2_.widget);
         _loc3_.seconds = param1;
         setCaption(param1 > 0 ? _timeRemainingKey : _expiredKey);
      }
      
      private function setCaption(param1:String) : void
      {
         var _loc3_:_SafeCls_1728 = _window.findChildByName("timer_caption_txt");
         var _loc2_:Boolean = param1 != null && param1 != "";
         _loc3_.visible = _loc2_;
         if(_loc2_)
         {
            _loc3_.caption = "${" + param1 + "}";
         }
      }
      
      public function get landingView() : HabboLandingView
      {
         return _landingView;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2433 = "_-f1n"
 * @identifier _SafeCls_4505 = "_-B2G"
 * @identifier _SafeCls_4533 = "_-K14"
 * @identifier _SafeStr_8520 = "_-Jg"
 */
