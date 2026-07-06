package com.sulake.habbo.moderation
{
   import _SafePkg_2439._SafeCls_2984;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class HideDiscussionMessage
   {
      
      private var _main:ModerationManager;
      
      private var _popup:ChatlogCtrl;
      
      private var _groupId:int;
      
      private var _SafeStr_4866:int;
      
      private var _SafeStr_7944:int;
      
      public function HideDiscussionMessage(param1:ModerationManager, param2:ChatlogCtrl, param3:_SafeCls_1728, param4:int, param5:int, param6:int)
      {
         super();
         _main = param1;
         _popup = param2;
         _groupId = param4;
         _SafeStr_4866 = param5;
         _SafeStr_7944 = param6;
         param3.procedure = onClick;
      }
      
      private function onClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _popup.dispose();
         _main.connection.send(new _SafeCls_2984(_groupId,_SafeStr_4866,_SafeStr_7944,20));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2984 = "_-61I"
 * @identifier _SafePkg_2439 = "_-82k"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_7944 = "_-L2E"
 */
