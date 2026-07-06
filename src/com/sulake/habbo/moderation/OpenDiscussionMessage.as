package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class OpenDiscussionMessage
   {
      
      private var _main:ModerationManager;
      
      private var _groupId:int;
      
      private var _SafeStr_4866:int;
      
      private var _SafeStr_7944:int;
      
      public function OpenDiscussionMessage(param1:ModerationManager, param2:_SafeCls_1728, param3:int, param4:int, param5:int)
      {
         super();
         _main = param1;
         _groupId = param3;
         _SafeStr_4866 = param4;
         _SafeStr_7944 = param5;
         param2.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.openThreadMessage(_groupId,_SafeStr_4866,_SafeStr_7944);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_7944 = "_-L2E"
 */
