package com.sulake.habbo.utils
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class _SafeCls_3877
   {
      
      public function _SafeCls_3877()
      {
         super();
      }
      
      public static function setup(param1:_SafeCls_1828, param2:Function) : void
      {
         var _loc3_:_SafeCls_1728 = param1.findChildByName("user_info_region");
         _loc3_.addEventListener("WME_OVER",onUserInfoMouseOver);
         _loc3_.addEventListener("WME_OUT",onUserInfoMouseOut);
         _loc3_.addEventListener("WME_CLICK",param2);
      }
      
      private static function onUserInfoMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc2_:IRegionWindow = IRegionWindow(param1.target);
         setUserInfoState(true,_loc2_);
      }
      
      private static function onUserInfoMouseOut(param1:_SafeCls_1884) : void
      {
         var _loc2_:IRegionWindow = IRegionWindow(param1.target);
         setUserInfoState(false,_loc2_);
      }
      
      public static function setUserInfoState(param1:Boolean, param2:_SafeCls_1828) : void
      {
         param2.findChildByName("icon_eye_off").visible = !param1;
         param2.findChildByName("icon_eye_over").visible = param1;
      }
      
      public static function onEntry(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_OVER")
         {
            _SafeCls_3877.setUserInfoState(true,_SafeCls_1828(param2.parent));
         }
         else if(param1.type == "WME_OUT")
         {
            _SafeCls_3877.setUserInfoState(false,_SafeCls_1828(param2.parent));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3877 = "_-i1G"
 */
