package com.sulake.habbo.session.handler
{
   import _SafePkg_1731._SafeCls_3746;
   import _SafePkg_1731._SafeCls_3819;
   import _SafePkg_1731._SafeCls_3489;
   import _SafePkg_1731._SafeCls_3930;
   import _SafePkg_2213._SafeCls_3914;
   import _SafePkg_2213._SafeCls_3585;
   import _SafePkg_2213._SafeCls_3307;
   import _SafePkg_2213._SafeCls_3828;
   import _SafePkg_2213._SafeCls_3646;
   import _SafePkg_2213._SafeCls_3234;
   import _SafePkg_1891._SafeCls_2668;
   import _SafePkg_1891._SafeCls_3613;
   import _SafePkg_2918._SafeCls_3507;
   import _SafePkg_2918._SafeCls_3568;
   import _SafePkg_2918._SafeCls_2917;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   
   public class RoomChatHandler extends BaseHandler
   {
      
      public function RoomChatHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_3828(onRoomChat));
         param1.addMessageEvent(new _SafeCls_3234(onRoomWhisper));
         param1.addMessageEvent(new _SafeCls_3914(onRoomShout));
         param1.addMessageEvent(new _SafeCls_3646(onSpecialSystemChat));
         param1.addMessageEvent(new _SafeCls_3930(onRespectNotification));
         param1.addMessageEvent(new _SafeCls_3819(onPetRespectNotification));
         param1.addMessageEvent(new _SafeCls_3489(onPetSupplementedNotification));
         param1.addMessageEvent(new _SafeCls_3307(onFloodControl));
         param1.addMessageEvent(new _SafeCls_3746(onHandItemNotification));
         param1.addMessageEvent(new _SafeCls_3585(onRemainingMutePeriod));
      }
      
      private function onRoomChat(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3828 = null;
         var _loc4_:IRoomSession = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_2917 = null;
         if(listener && listener.events)
         {
            _loc2_ = param1 as _SafeCls_3828;
            if(_loc2_ && _loc2_.getParser())
            {
               _loc4_ = listener.getSession(_SafeStr_4591);
               if(_loc4_ == null)
               {
                  return;
               }
               _loc5_ = "RSCE_CHAT_EVENT";
               _loc6_ = 0;
               _loc3_ = _loc2_.getParser();
               if(_loc3_.trackingId != -1)
               {
                  _loc4_.receivedChatWithTrackingId(_loc3_.trackingId);
               }
               listener.events.dispatchEvent(new RoomSessionChatEvent(_loc5_,_loc4_,_loc3_.userId,_loc3_.text,_loc6_,_loc3_.styleId,_loc3_.links));
            }
         }
      }
      
      private function onSpecialSystemChat(param1:IMessageEvent) : void
      {
         if(param1 == null || listener == null || listener.events == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3646 = param1 as _SafeCls_3646;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3507 = _loc2_.getParser();
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1826 = _loc5_.userDataManager.getUserDataByIndex(_loc4_.userIndex);
         if(_loc3_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionChatEvent("RSCE_CHAT_EVENT",_loc5_,_loc3_.roomObjectId,"",12,1,null,_loc4_.specialSystemType));
      }
      
      private function onRespectNotification(param1:IMessageEvent) : void
      {
         var _loc4_:IRoomSession = null;
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc3_:_SafeCls_1826 = null;
         var _loc6_:String = null;
         var _loc2_:_SafeCls_3930 = param1 as _SafeCls_3930;
         if(listener && listener.events)
         {
            _loc4_ = listener.getSession(_SafeStr_4591);
            if(_loc4_ == null)
            {
               return;
            }
            _loc5_ = "RSCE_CHAT_EVENT";
            _loc7_ = 3;
            _loc3_ = _loc4_.userDataManager.getUserData(_loc2_.userId);
            if(_loc3_ == null)
            {
               return;
            }
            _loc6_ = "";
            listener.events.dispatchEvent(new RoomSessionChatEvent(_loc5_,_loc4_,_loc3_.roomObjectId,_loc6_,_loc7_,1));
         }
      }
      
      private function onPetRespectNotification(param1:_SafeCls_3819) : void
      {
         if(param1 == null || listener == null || listener.events == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2668 = param1.getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc6_:int = 4;
         if(_loc3_.isTreat())
         {
            _loc6_ = 6;
         }
         var _loc2_:_SafeCls_1826 = _loc4_.userDataManager.getPetUserData(_loc3_.petData.id);
         if(_loc2_ == null)
         {
            return;
         }
         listener.events.dispatchEvent(new RoomSessionChatEvent("RSCE_CHAT_EVENT",_loc4_,_loc2_.roomObjectId,"",_loc6_,1));
      }
      
      private function onPetSupplementedNotification(param1:_SafeCls_3489) : void
      {
         if(param1 == null || listener == null || listener.events == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3613 = param1.getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc8_:int = 7;
         switch(_loc3_.supplementType - 2)
         {
            case 0:
               _loc8_ = 7;
               break;
            case 1:
               _loc8_ = 8;
               break;
            case 2:
               _loc8_ = 9;
         }
         var _loc2_:_SafeCls_1826 = _loc4_.userDataManager.getPetUserData(_loc3_.petId);
         if(_loc2_ == null)
         {
            return;
         }
         var _loc6_:int = -1;
         var _loc5_:_SafeCls_1826 = _loc4_.userDataManager.getUserData(_loc3_.userId);
         if(_loc5_ != null)
         {
            _loc6_ = _loc5_.roomObjectId;
         }
         listener.events.dispatchEvent(new RoomSessionChatEvent("RSCE_CHAT_EVENT",_loc4_,_loc2_.roomObjectId,"",_loc8_,1,null,_loc6_));
      }
      
      private function onHandItemNotification(param1:_SafeCls_3746) : void
      {
         var _loc2_:IRoomSession = null;
         if(listener && listener.events)
         {
            _loc2_ = listener.getSession(_SafeStr_4591);
            if(_loc2_)
            {
               listener.events.dispatchEvent(new RoomSessionChatEvent("RSCE_CHAT_EVENT",_loc2_,param1.giverUserId,"",5,1,null,param1.handItemType));
            }
         }
      }
      
      private function onRemainingMutePeriod(param1:_SafeCls_3585) : void
      {
         var _loc2_:IRoomSession = null;
         if(listener && listener.events)
         {
            _loc2_ = listener.getSession(_SafeStr_4591);
            if(_loc2_)
            {
               listener.events.dispatchEvent(new RoomSessionChatEvent("RSCE_CHAT_EVENT",_loc2_,_loc2_.ownUserRoomId,"",10,1,null,param1.secondsRemaining));
            }
         }
      }
      
      private function onRoomWhisper(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3234 = null;
         var _loc4_:IRoomSession = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_2917 = null;
         if(listener && listener.events)
         {
            _loc2_ = param1 as _SafeCls_3234;
            if(_loc2_ && _loc2_.getParser())
            {
               _loc4_ = listener.getSession(_SafeStr_4591);
               if(_loc4_ == null)
               {
                  return;
               }
               _loc5_ = "RSCE_CHAT_EVENT";
               _loc6_ = 1;
               _loc3_ = _loc2_.getParser();
               listener.events.dispatchEvent(new RoomSessionChatEvent(_loc5_,_loc4_,_loc3_.userId,_loc3_.text,_loc6_,_loc3_.styleId,_loc3_.links));
            }
         }
      }
      
      private function onRoomShout(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3914 = null;
         var _loc4_:IRoomSession = null;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_2917 = null;
         if(listener && listener.events)
         {
            _loc2_ = param1 as _SafeCls_3914;
            if(_loc2_ && _loc2_.getParser())
            {
               _loc4_ = listener.getSession(_SafeStr_4591);
               if(_loc4_ == null)
               {
                  return;
               }
               _loc5_ = "RSCE_CHAT_EVENT";
               _loc6_ = 2;
               _loc3_ = _loc2_.getParser();
               listener.events.dispatchEvent(new RoomSessionChatEvent(_loc5_,_loc4_,_loc3_.userId,_loc3_.text,_loc6_,_loc3_.styleId,_loc3_.links));
            }
         }
      }
      
      private function onFloodControl(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3568 = null;
         var _loc4_:IRoomSession = null;
         var _loc2_:int = 0;
         if(listener && listener.events)
         {
            _loc3_ = (param1 as _SafeCls_3307).getParser();
            _loc4_ = listener.getSession(_SafeStr_4591);
            if(_loc4_ == null)
            {
               return;
            }
            _loc2_ = _loc3_.seconds;
            _SafeCls_51.log("received flood control event for " + _loc2_ + " seconds");
            listener.events.dispatchEvent(new RoomSessionChatEvent("RSCE_FLOOD_EVENT",_loc4_,-1,"" + _loc2_,0,0,null));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2668 = "_-8Z"
 * @identifier _SafeCls_2917 = "_-k10"
 * @identifier _SafeCls_3234 = "_-TP"
 * @identifier _SafeCls_3307 = "_-42O"
 * @identifier _SafeCls_3489 = "_-L1k"
 * @identifier _SafeCls_3507 = "_-42U"
 * @identifier _SafeCls_3568 = "_-6y"
 * @identifier _SafeCls_3585 = "_-11Z"
 * @identifier _SafeCls_3613 = "_-k1p"
 * @identifier _SafeCls_3646 = "_-PR"
 * @identifier _SafeCls_3746 = "_-42o"
 * @identifier _SafeCls_3819 = "_-EI"
 * @identifier _SafeCls_3828 = "_-P2M"
 * @identifier _SafeCls_3914 = "_-11P"
 * @identifier _SafeCls_3930 = "_-Z2s"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_4591 = "_-Ce"
 */
