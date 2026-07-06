package com.sulake.habbo.freeflowchat.data
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.game.events.GameChatEvent;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.IVector3d;
   import flash.utils.getTimer;
   
   public class ChatEventHandler implements _SafeCls_47
   {
      
      public static const CHAT_STYLE_SNOWWAR_RED:int = 120;
      
      public static const CHAT_STYLE_SNOWWAR_BLUE:int = 121;
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _SafeStr_10000:uint = 0;
      
      private var _SafeStr_7391:uint = 0;
      
      public function ChatEventHandler(param1:HabboFreeFlowChat)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_4617.roomSessionManager.events.addEventListener("RSCE_CHAT_EVENT",onRoomChat);
         if(_SafeStr_4617.gameManager)
         {
            _SafeStr_4617.gameManager.events.addEventListener("gce_game_chat",gameEventHandler);
         }
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_4617)
            {
               _SafeStr_4617.roomSessionManager.events.removeEventListener("RSCE_CHAT_EVENT",onRoomChat);
               _SafeStr_4617.gameManager.events.removeEventListener("gce_game_chat",gameEventHandler);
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
         var _loc3_:_SafeCls_1826 = _SafeStr_4617.roomSessionManager.getSession(param1.session.roomId).userDataManager.getUserDataByIndex(param1.userId);
         if(_loc3_ != null && _SafeStr_4617.sessionDataManager.isBlocked(_loc3_.webID))
         {
            return;
         }
         var _loc4_:IRoomObject = _SafeStr_4617.roomEngine.getRoomObject(param1.session.roomId,param1.userId,100);
         var _loc5_:IVector3d = null;
         if(_loc4_ != null)
         {
            _loc5_ = _loc4_.getLocation();
         }
         var _loc2_:uint = uint(getTimer());
         if(_loc2_ == _SafeStr_10000)
         {
            _SafeStr_7391 = _SafeStr_7391 + 1;
         }
         else
         {
            _SafeStr_7391 = 0;
         }
         _SafeStr_4617.insertChat(new ChatItem(param1,_loc2_ + _SafeStr_7391,_loc5_,param1.extraParam));
         _SafeStr_10000 = _loc2_;
      }
      
      private function gameEventHandler(param1:GameChatEvent) : void
      {
         var _loc3_:int = param1.teamId == 1 ? 121 : 120;
         var _loc2_:RoomSessionChatEvent = new RoomSessionChatEvent("RSCE_CHAT_EVENT",null,param1.userId,param1.message,0,_loc3_);
         _SafeStr_4617.insertChat(new ChatItem(_loc2_,getTimer(),null,0,param1.locX,param1.color,param1.figure,param1.name));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_7391 = "_-ej"
 * @identifier _SafeStr_10000 = "_-K2P"
 */
