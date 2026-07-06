package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class OpenRoomInSpectatorMode
   {
      
      private var _main:ModerationManager;
      
      private var _SafeStr_6722:int;
      
      public function OpenRoomInSpectatorMode(param1:ModerationManager, param2:_SafeCls_1728, param3:int)
      {
         super();
         _main = param1;
         _SafeStr_6722 = param3;
         param2.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.goToRoom(_SafeStr_6722);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_6722 = "_-eY"
 */
