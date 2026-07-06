package com.sulake.habbo.messenger.events
{
   import flash.events.Event;
   
   public class MiniMailMessageEvent extends Event
   {
      
      public static const NEW_MESSAGE_NOTIFICATION:String = "MMME_new";
      
      public static const _SafeStr_11142:String = "MMME_unread";
      
      private var _SafeStr_9710:int;
      
      public function MiniMailMessageEvent(param1:String, param2:int = -1)
      {
         super(param1);
         _SafeStr_9710 = param2;
      }
      
      public function get unreadCount() : int
      {
         return _SafeStr_9710;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9710 = "_-qU"
 * @identifier _SafeStr_11142 = "_-Mw"
 */
