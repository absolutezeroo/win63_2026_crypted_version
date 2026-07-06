package com.sulake.habbo.session.handler
{
   import _SafePkg_2704._SafeCls_3396;
   import _SafePkg_2704._SafeCls_3698;
   import _SafePkg_2704._SafeCls_2966;
   import _SafePkg_2768._SafeCls_3692;
   import _SafePkg_2768._SafeCls_3027;
   import _SafePkg_2768._SafeCls_3820;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionPollEvent;
   
   public class PollHandler extends BaseHandler
   {
      
      public function PollHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(!param1)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_3820(onPollContentsEvent));
         param1.addMessageEvent(new _SafeCls_3692(onPollOfferEvent));
         param1.addMessageEvent(new _SafeCls_3027(onPollErrorEvent));
      }
      
      private function onPollOfferEvent(param1:_SafeCls_3692) : void
      {
         var _loc4_:RoomSessionPollEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3698 = param1.getParser();
         _loc4_ = new RoomSessionPollEvent("RSPE_POLL_OFFER",_loc3_,_loc2_.id);
         _loc4_.summary = _loc2_.headline;
         _loc4_.summary = _loc2_.summary;
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onPollErrorEvent(param1:_SafeCls_3027) : void
      {
         var _loc4_:RoomSessionPollEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2966 = param1.getParser();
         _loc4_ = new RoomSessionPollEvent("RSPE_POLL_ERROR",_loc3_,-1);
         _loc4_.headline = "???";
         _loc4_.summary = "???";
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onPollContentsEvent(param1:_SafeCls_3820) : void
      {
         var _loc4_:RoomSessionPollEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3396 = param1.getParser();
         _loc4_ = new RoomSessionPollEvent("RSPE_POLL_CONTENT",_loc3_,_loc2_.id);
         _loc4_.startMessage = _loc2_.startMessage;
         _loc4_.endMessage = _loc2_.endMessage;
         _loc4_.numQuestions = _loc2_.numQuestions;
         _loc4_.questionArray = _loc2_.questionArray;
         _loc4_.npsPoll = _loc2_.npsPoll;
         listener.events.dispatchEvent(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2966 = "_-Zh"
 * @identifier _SafeCls_3027 = "_-d1V"
 * @identifier _SafeCls_3396 = "_-AB"
 * @identifier _SafeCls_3692 = "_-81"
 * @identifier _SafeCls_3698 = "_-J2L"
 * @identifier _SafeCls_3820 = "_-nF"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafePkg_2768 = "_-D2e"
 * @identifier _SafeStr_4591 = "_-Ce"
 */
