package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class _SafeCls_4540 implements IElementHandler, _SafeCls_47
   {
      
      private var _landingView:HabboLandingView;
      
      private var _SafeStr_5520:String;
      
      public function _SafeCls_4540()
      {
         super();
      }
      
      public function dispose() : void
      {
         _landingView = null;
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         _landingView = param1;
         var _loc5_:String = param3[1];
         _SafeStr_5520 = param3[2];
         param2.procedure = onLink;
         _SafeCls_1828(param2).findChildByName("link_txt").caption = "${" + _loc5_ + "}";
      }
      
      private function onLink(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.windowManager.alert("${catalog.alert.external.link.title}","${catalog.alert.external.link.desc}",0,null);
            HabboWebTools.openWebPage(_SafeStr_5520);
            _landingView.tracking.trackGoogle("landingView","click_link");
         }
      }
      
      public function refresh() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4540 = "_-m1U"
 * @identifier _SafeStr_5520 = "_-57"
 */
