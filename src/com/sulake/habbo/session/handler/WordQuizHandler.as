package com.sulake.habbo.session.handler
{
   import _SafePkg_2704._SafeCls_2703;
   import _SafePkg_2704._SafeCls_3271;
   import _SafePkg_2704._SafeCls_3020;
   import _SafePkg_2768._SafeCls_3093;
   import _SafePkg_2768._SafeCls_2767;
   import _SafePkg_2768._SafeCls_2782;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionWordQuizEvent;
   
   public class WordQuizHandler extends BaseHandler
   {
      
      public function WordQuizHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(!param1)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_2782(onQuestionStatus));
         param1.addMessageEvent(new _SafeCls_3093(onQuestionAnsweredEvent));
         param1.addMessageEvent(new _SafeCls_2767(onQuestionFinishedEvent));
      }
      
      private function onQuestionStatus(param1:_SafeCls_2782) : void
      {
         var _loc4_:RoomSessionWordQuizEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3271 = param1.getParser();
         _loc4_ = new RoomSessionWordQuizEvent("RWPUW_NEW_QUESTION",_loc3_,_loc2_.pollId);
         _loc4_.question = _loc2_.question;
         _loc4_.duration = _loc2_.duration;
         _loc4_.pollType = _loc2_.pollType;
         _loc4_.questionId = _loc2_.questionId;
         _loc4_.pollId = _loc2_.pollId;
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onQuestionAnsweredEvent(param1:_SafeCls_3093) : void
      {
         var _loc4_:RoomSessionWordQuizEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3020 = param1.getParser();
         _loc4_ = new RoomSessionWordQuizEvent("RWPUW_QUESTION_ANSWERED",_loc3_,_loc2_.userId);
         _loc4_.value = _loc2_.value;
         _loc4_.userId = _loc2_.userId;
         _loc4_.answerCounts = _loc2_.answerCounts;
         listener.events.dispatchEvent(_loc4_);
      }
      
      private function onQuestionFinishedEvent(param1:_SafeCls_2767) : void
      {
         var _loc4_:RoomSessionWordQuizEvent = null;
         if(!param1)
         {
            return;
         }
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2703 = param1.getParser();
         _loc4_ = new RoomSessionWordQuizEvent("RWPUW_QUESION_FINSIHED",_loc3_);
         _loc4_.questionId = _loc2_.questionId;
         _loc4_.answerCounts = _loc2_.answerCounts;
         listener.events.dispatchEvent(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2703 = "_-51W"
 * @identifier _SafeCls_2767 = "_-R1E"
 * @identifier _SafeCls_2782 = "_-S2W"
 * @identifier _SafeCls_3020 = "_-hB"
 * @identifier _SafeCls_3093 = "_-K1V"
 * @identifier _SafeCls_3271 = "_-Z7"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafePkg_2768 = "_-D2e"
 * @identifier _SafeStr_4591 = "_-Ce"
 */
