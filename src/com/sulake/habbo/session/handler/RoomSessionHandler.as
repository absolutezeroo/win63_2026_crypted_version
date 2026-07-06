package com.sulake.habbo.session.handler
{
   import _SafePkg_1929._SafeCls_3426;
   import _SafePkg_1929._SafeCls_3236;
   import _SafePkg_1929._SafeCls_3618;
   import _SafePkg_1929._SafeCls_2828;
   import _SafePkg_1929._SafeCls_2030;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_2008._SafeCls_2480;
   import _SafePkg_1744._SafeCls_3217;
   import _SafePkg_1744._SafeCls_3844;
   import _SafePkg_1744._SafeCls_3109;
   import _SafePkg_1744._SafeCls_2711;
   import _SafePkg_1744._SafeCls_2760;
   import _SafePkg_1744._SafeCls_1743;
   import _SafePkg_2064._SafeCls_2583;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionDoorbellEvent;
   import com.sulake.habbo.session.events.RoomSessionQueueEvent;
   
   public class RoomSessionHandler extends BaseHandler
   {
      
      public static const _SafeStr_11404:String = "RS_CONNECTED";
      
      public static const _SafeStr_10784:String = "RS_READY";
      
      public static const _SafeStr_11557:String = "RS_DISCONNECTED";
      
      public function RoomSessionHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_3236(onRoomConnected));
         param1.addMessageEvent(new _SafeCls_3618(onFlatAccessible));
         param1.addMessageEvent(new _SafeCls_2030(onRoomReady));
         param1.addMessageEvent(new _SafeCls_1928(onRoomDisconnected));
         param1.addMessageEvent(new _SafeCls_2480(onFlatAccessDenied));
         param1.addMessageEvent(new _SafeCls_3426(onRoomQueueStatus));
         param1.addMessageEvent(new _SafeCls_2828(onYouAreSpectator));
      }
      
      private function onRoomConnected(param1:_SafeCls_3236) : void
      {
         var _loc2_:_SafeCls_2760 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         if(listener)
         {
            listener.sessionUpdate(_loc2_.flatId,"RS_CONNECTED");
         }
      }
      
      private function onFlatAccessible(param1:_SafeCls_3618) : void
      {
         var _loc3_:IRoomSession = null;
         var _loc2_:_SafeCls_3844 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc2_.userName;
         if(_loc4_ != null && _loc4_.length > 0)
         {
            if(listener && listener.events)
            {
               _loc3_ = listener.getSession(_loc2_.flatId);
               if(_loc3_ != null)
               {
                  listener.events.dispatchEvent(new RoomSessionDoorbellEvent("RSDE_ACCEPTED",_loc3_,_loc4_));
               }
            }
         }
      }
      
      private function onRoomReady(param1:_SafeCls_2030) : void
      {
         var _loc2_:_SafeCls_1743 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:int = _loc2_.roomId;
         ErrorReportStorage.addDebugData("RoomID","Room id: " + _loc3_);
         if(listener)
         {
            listener.sessionReinitialize(_loc3_,_loc3_);
            listener.sessionUpdate(_loc3_,"RS_READY");
         }
      }
      
      private function onFlatAccessDenied(param1:_SafeCls_2480) : void
      {
         var _loc3_:IRoomSession = null;
         var _loc2_:_SafeCls_2583 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc2_.userName;
         if(_loc4_ == null || _loc4_.length == 0)
         {
            if(listener)
            {
               listener.sessionUpdate(_loc2_.flatId,"RS_DISCONNECTED");
            }
         }
         else if(listener && listener.events)
         {
            _loc3_ = listener.getSession(_loc2_.flatId);
            if(_loc3_ != null)
            {
               listener.events.dispatchEvent(new RoomSessionDoorbellEvent("RSDE_REJECTED",_loc3_,_loc4_));
            }
         }
      }
      
      private function onRoomDisconnected(param1:IMessageEvent) : void
      {
         var _loc2_:int = _SafeStr_4591;
         ErrorReportStorage.addDebugData("RoomID","");
         if(listener)
         {
            listener.sessionUpdate(_loc2_,"RS_DISCONNECTED");
         }
      }
      
      private function onRoomQueueStatus(param1:_SafeCls_3426) : void
      {
         var _loc5_:_SafeCls_3109 = null;
         var _loc6_:RoomSessionQueueEvent = null;
         var _loc2_:Array = null;
         if(listener == null || listener.events == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3217 = param1.getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:IRoomSession = listener.getSession(_loc3_.flatId);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc8_:Array = _loc3_.getQueueSetTargets();
         var _loc9_:int = _loc3_.activeTarget;
         for each(var _loc10_ in _loc8_)
         {
            _loc5_ = _loc3_.getQueueSet(_loc10_);
            _loc6_ = new RoomSessionQueueEvent(_loc4_,_loc5_.name,_loc5_.target,_loc5_.target == _loc9_);
            _loc2_ = _loc5_.queueTypes;
            for each(var _loc7_ in _loc2_)
            {
               _loc6_.addQueue(_loc7_,_loc5_.getQueueSize(_loc7_));
            }
            listener.events.dispatchEvent(_loc6_);
         }
      }
      
      private function onYouAreSpectator(param1:_SafeCls_2828) : void
      {
         if(listener == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2711 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_loc2_.flatId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.isSpectatorMode = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1743 = "_-ra"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_2030 = "_-rZ"
 * @identifier _SafeCls_2480 = "_-r1X"
 * @identifier _SafeCls_2583 = "_-3S"
 * @identifier _SafeCls_2711 = "_-W8"
 * @identifier _SafeCls_2760 = "_-g6"
 * @identifier _SafeCls_2828 = "_-H1A"
 * @identifier _SafeCls_3109 = "_-QZ"
 * @identifier _SafeCls_3217 = "_-42D"
 * @identifier _SafeCls_3236 = "_-7C"
 * @identifier _SafeCls_3426 = "_-5U"
 * @identifier _SafeCls_3618 = "_-A18"
 * @identifier _SafeCls_3844 = "_-CV"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4591 = "_-Ce"
 * @identifier _SafeStr_10784 = "_-O1p"
 * @identifier _SafeStr_11404 = "_-B10"
 * @identifier _SafeStr_11557 = "_-YB"
 */
