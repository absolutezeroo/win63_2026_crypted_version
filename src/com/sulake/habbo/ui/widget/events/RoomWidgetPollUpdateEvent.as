package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPollUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const OFFER:String = "RWPUW_OFFER";
      
      public static const ERROR:String = "RWPUW_ERROR";
      
      public static const CONTENT:String = "RWPUW_CONTENT";
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_7556:String;
      
      private var _headline:String;
      
      private var _SafeStr_7436:int = 0;
      
      private var _startMessage:String = "";
      
      private var _endMessage:String = "";
      
      private var _questionArray:Array = null;
      
      private var _SafeStr_10002:String = "";
      
      private var _SafeStr_7681:Boolean = false;
      
      public function RoomWidgetPollUpdateEvent(param1:int, param2:String, param3:Boolean = false, param4:Boolean = false)
      {
         _SafeStr_4872 = param1;
         super(param2,param3,param4);
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get summary() : String
      {
         return _SafeStr_7556;
      }
      
      public function set summary(param1:String) : void
      {
         _SafeStr_7556 = param1;
      }
      
      public function get headline() : String
      {
         return _headline;
      }
      
      public function set headline(param1:String) : void
      {
         _headline = param1;
      }
      
      public function get numQuestions() : int
      {
         return _SafeStr_7436;
      }
      
      public function set numQuestions(param1:int) : void
      {
         _SafeStr_7436 = param1;
      }
      
      public function get startMessage() : String
      {
         return _startMessage;
      }
      
      public function set startMessage(param1:String) : void
      {
         _startMessage = param1;
      }
      
      public function get endMessage() : String
      {
         return _endMessage;
      }
      
      public function set endMessage(param1:String) : void
      {
         _endMessage = param1;
      }
      
      public function get questionArray() : Array
      {
         return _questionArray;
      }
      
      public function set questionArray(param1:Array) : void
      {
         _questionArray = param1;
      }
      
      public function get pollType() : String
      {
         return _SafeStr_10002;
      }
      
      public function set pollType(param1:String) : void
      {
         _SafeStr_10002 = param1;
      }
      
      public function get npsPoll() : Boolean
      {
         return _SafeStr_7681;
      }
      
      public function set npsPoll(param1:Boolean) : void
      {
         _SafeStr_7681 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7436 = "_-C2k"
 * @identifier _SafeStr_7556 = "_-J1b"
 * @identifier _SafeStr_7681 = "_-r1I"
 * @identifier _SafeStr_10002 = "_-QY"
 */
