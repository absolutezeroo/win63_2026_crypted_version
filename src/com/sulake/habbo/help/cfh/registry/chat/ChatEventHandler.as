package com.sulake.habbo.help.cfh.registry.chat
{
   import _SafePkg_2008._SafeCls_2172;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style.ChatStyle;
   import com.sulake.habbo.help.HabboHelp;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   
   public class ChatEventHandler implements _SafeCls_47
   {
      
      private var _SafeStr_4617:HabboHelp;
      
      public function ChatEventHandler(param1:HabboHelp)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_4617.roomSessionManager.events.addEventListener("RSCE_CHAT_EVENT",onRoomChat);
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4617)
            {
               _SafeStr_4617.roomSessionManager.events.removeEventListener("RSCE_CHAT_EVENT",onRoomChat);
               _SafeStr_4617 = null;
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4617 == null;
      }
      
      private function onRoomChat(param1:RoomSessionChatEvent) : void
      {
         var _loc2_:_SafeCls_1826 = _SafeStr_4617.roomSessionManager.getSession(param1.session.roomId).userDataManager.getUserDataByIndex(param1.userId);
         var _loc3_:_SafeCls_2172 = _SafeStr_4617.navigator.enteredGuestRoomData;
         if(!_loc2_ || _loc2_.type != 1 || !_loc3_)
         {
            return;
         }
         if(_SafeStr_4617.sessionDataManager.isBlocked(_loc2_.webID))
         {
            return;
         }
         var _loc4_:String = _loc3_ ? _loc3_.roomName : "Unknown Room";
         var _loc5_:ChatStyle = _SafeStr_4617.freeFlowChat.chatStyleLibrary.getStyle(param1.style) as ChatStyle;
         if(!_loc5_.isNotification)
         {
            _SafeStr_4617.chatRegistry.addItem(param1.session.roomId,_loc4_,_loc2_.webID,_loc2_.name,param1.text);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4617 = "_-Q15"
 */
