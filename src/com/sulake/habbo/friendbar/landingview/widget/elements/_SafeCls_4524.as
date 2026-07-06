package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.ILayoutNameProvider;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4524 implements IElementHandler, _SafeCls_47, ILayoutNameProvider
   {
      
      private var _landingView:HabboLandingView;
      
      private var _window:_SafeCls_1728;
      
      public function _SafeCls_4524()
      {
         super();
      }
      
      public function get layoutName() : String
      {
         return "element_button";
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
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         _landingView = param1;
         _window = param2;
         var _loc5_:String = param3[1];
         param2.procedure = onButton;
         param2.caption = "${" + _loc5_ + "}";
      }
      
      private function onButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            onClick();
         }
      }
      
      protected function onClick() : void
      {
      }
      
      public function refresh() : void
      {
      }
      
      public function get landingView() : HabboLandingView
      {
         return _landingView;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4524 = "_-fk"
 */
