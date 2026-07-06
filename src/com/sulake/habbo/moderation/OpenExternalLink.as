package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   
   public class OpenExternalLink
   {
      
      private var _SafeStr_5520:String;
      
      public function OpenExternalLink(param1:ModerationManager, param2:_SafeCls_1728, param3:String)
      {
         super();
         param2.procedure = onClick;
         _SafeStr_5520 = param3;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         navigateToURL(new URLRequest(_SafeStr_5520),"_blank");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_5520 = "_-57"
 */
