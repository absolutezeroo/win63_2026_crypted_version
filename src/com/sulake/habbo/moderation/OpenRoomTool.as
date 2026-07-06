package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   
   public class OpenRoomTool
   {
      
      private var _frame:_SafeCls_2110;
      
      private var _main:ModerationManager;
      
      private var _SafeStr_6722:int;
      
      public function OpenRoomTool(param1:_SafeCls_2110, param2:ModerationManager, param3:_SafeCls_1728, param4:int)
      {
         super();
         _frame = param1;
         _main = param2;
         _SafeStr_6722 = param4;
         param3.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new RoomToolCtrl(_main,_SafeStr_6722),_frame,false,false,true);
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_6722 = "_-eY"
 */
