package com.sulake.habbo.session.events
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.session.IRoomSession;
   import flash.utils.Dictionary;
   
   public class RoomSessionWordQuizEvent extends RoomSessionEvent
   {
      
      public static const _SafeStr_10396:String = "RWPUW_NEW_QUESTION";
      
      public static const FINISHED:String = "RWPUW_QUESION_FINSIHED";
      
      public static const _SafeStr_10426:String = "RWPUW_QUESTION_ANSWERED";
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_8269:String = null;
      
      private var _SafeStr_7761:int = -1;
      
      private var _SafeStr_7612:int = -1;
      
      private var _SafeStr_7633:int = -1;
      
      private var _SafeStr_5003:Dictionary = null;
      
      private var _SafeStr_5971:int = -1;
      
      private var _SafeStr_4717:String;
      
      private var _SafeStr_7202:_SafeCls_481;
      
      public function RoomSessionWordQuizEvent(param1:String, param2:IRoomSession, param3:int = -1)
      {
         _SafeStr_4872 = param3;
         super(param1,param2);
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get pollType() : String
      {
         return _SafeStr_8269;
      }
      
      public function set pollType(param1:String) : void
      {
         _SafeStr_8269 = param1;
      }
      
      public function get pollId() : int
      {
         return _SafeStr_7761;
      }
      
      public function set pollId(param1:int) : void
      {
         _SafeStr_7761 = param1;
      }
      
      public function get questionId() : int
      {
         return _SafeStr_7612;
      }
      
      public function set questionId(param1:int) : void
      {
         _SafeStr_7612 = param1;
      }
      
      public function get duration() : int
      {
         return _SafeStr_7633;
      }
      
      public function set duration(param1:int) : void
      {
         _SafeStr_7633 = param1;
      }
      
      public function get question() : Dictionary
      {
         return _SafeStr_5003;
      }
      
      public function set question(param1:Dictionary) : void
      {
         _SafeStr_5003 = param1;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function set userId(param1:int) : void
      {
         _SafeStr_5971 = param1;
      }
      
      public function get value() : String
      {
         return _SafeStr_4717;
      }
      
      public function set value(param1:String) : void
      {
         _SafeStr_4717 = param1;
      }
      
      public function get answerCounts() : _SafeCls_481
      {
         return _SafeStr_7202;
      }
      
      public function set answerCounts(param1:_SafeCls_481) : void
      {
         _SafeStr_7202 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5003 = "_-ZU"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7202 = "_-G1s"
 * @identifier _SafeStr_7612 = "_-V23"
 * @identifier _SafeStr_7633 = "_-K19"
 * @identifier _SafeStr_7761 = "_-u1E"
 * @identifier _SafeStr_8269 = "_-S1t"
 * @identifier _SafeStr_10396 = "_-Ld"
 * @identifier _SafeStr_10426 = "_-q1j"
 */
