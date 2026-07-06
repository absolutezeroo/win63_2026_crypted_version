package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class OpenUserInfo
   {
      
      private var _frame:_SafeCls_2110;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_5971:int;
      
      public function OpenUserInfo(param1:_SafeCls_2110, param2:ModerationManager, param3:_SafeCls_1728, param4:int)
      {
         super();
         _frame = param1;
         _main = param2;
         _SafeStr_5971 = param4;
         param3.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new UserInfoFrameCtrl(_main,_SafeStr_5971),_frame,false,false,true);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_5971 = "_-E11"
 */
