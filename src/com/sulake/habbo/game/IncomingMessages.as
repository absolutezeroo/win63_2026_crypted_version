package com.sulake.habbo.game
{
   import _SafePkg_2018._SafeCls_3440;
   import _SafePkg_2018._SafeCls_3669;
   import _SafePkg_2018._SafeCls_3755;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication._SafeCls_73;
   
   public class IncomingMessages implements _SafeCls_47
   {
      
      private var _gameManager:HabboGameManager;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function IncomingMessages(param1:HabboGameManager)
      {
         super();
         _gameManager = param1;
         var _loc2_:_SafeCls_73 = _gameManager.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3669(onHotelClosed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3755(onHotelClosed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3440(onHotelClosed));
      }
      
      public function dispose() : void
      {
         _gameManager = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function onHotelClosed(param1:IMessageEvent) : void
      {
         _gameManager.hotelClosed = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_3440 = "_-Nq"
 * @identifier _SafeCls_3669 = "_-a2z"
 * @identifier _SafeCls_3755 = "_-qd"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafeStr_5769 = "_-P3"
 */
