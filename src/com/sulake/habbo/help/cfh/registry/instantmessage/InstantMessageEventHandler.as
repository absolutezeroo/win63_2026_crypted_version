package com.sulake.habbo.help.cfh.registry.instantmessage
{
   import _SafePkg_1755._SafeCls_1887;
   import _SafePkg_1755._SafeCls_1765;
   import _SafePkg_1764._SafeCls_1936;
   import _SafePkg_1764._SafeCls_2280;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.help.HabboHelp;
   
   public class InstantMessageEventHandler implements _SafeCls_47
   {
      
      private var _SafeStr_4617:HabboHelp;
      
      public function InstantMessageEventHandler(param1:HabboHelp)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_4617.addMessageEvent(new _SafeCls_1936(onInstantMessage));
         _SafeStr_4617.addMessageEvent(new _SafeCls_2280(onRoomInvite));
      }
      
      public function onInstantMessage(param1:_SafeCls_1936) : void
      {
         var _loc2_:_SafeCls_1887 = param1.getParser();
         if(_loc2_.chatId < 0)
         {
            _SafeStr_4617.instantMessageRegistry.addItem(_loc2_.chatId,_loc2_.senderName,_loc2_.messageText);
         }
         else
         {
            _SafeStr_4617.instantMessageRegistry.addItem(_loc2_.chatId,_loc2_.senderName,_loc2_.messageText);
         }
      }
      
      public function onRoomInvite(param1:_SafeCls_2280) : void
      {
         var _loc2_:_SafeCls_1765 = param1.getParser();
         _SafeStr_4617.instantMessageRegistry.addItem(_loc2_.senderId,"",_loc2_.messageText);
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4617)
            {
               _SafeStr_4617 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4617 == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1765 = "_-Y2k"
 * @identifier _SafeCls_1887 = "_-R2r"
 * @identifier _SafeCls_1936 = "_-L1A"
 * @identifier _SafeCls_2280 = "_-m1I"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4617 = "_-Q15"
 */
