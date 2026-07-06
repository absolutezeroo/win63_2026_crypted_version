package com.sulake.habbo.util
{
   import _SafePkg_1727._SafeCls_3196;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.moderation.ModerationManager;
   
   public class VisitUserUtil
   {
      
      private var _main:ModerationManager;
      
      private var _SafeStr_5971:int;
      
      public function VisitUserUtil(param1:ModerationManager, param2:_SafeCls_1728, param3:int)
      {
         super();
         _main = param1;
         _SafeStr_5971 = param3;
         param2.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.connection.send(new _SafeCls_3196(_SafeStr_5971));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_3196 = "_-41Z"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafeStr_5971 = "_-E11"
 */
