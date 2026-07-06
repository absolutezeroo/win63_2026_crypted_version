package com.sulake.habbo.messenger
{
   import com.sulake.habbo.window.widgets._SafeCls_2676;
   import flash.utils.getTimer;
   
   public class ChatEntry
   {
      
      public static const TYPE_OWN_CHAT:int = 1;
      
      public static const TYPE_OTHER_CHAT:int = 2;
      
      public static const _SafeStr_10756:int = 3;
      
      public static const TYPE_INFO:int = 4;
      
      public static const _SafeStr_10731:int = 5;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_10038:int;
      
      private var _SafeStr_5626:_SafeCls_2676;
      
      private var _SafeStr_9522:int;
      
      private var _clientReceiveTime:int;
      
      private var _SafeStr_7126:int;
      
      private var _SafeStr_7944:String;
      
      private var _SafeStr_5658:int;
      
      private var _senderName:String;
      
      private var _SafeStr_7951:String;
      
      public function ChatEntry(param1:int, param2:int, param3:_SafeCls_2676, param4:int, param5:int = 0, param6:String = null, param7:String = null, param8:String = "", param9:int = 0)
      {
         super();
         _SafeStr_4778 = param1;
         _SafeStr_10038 = param2;
         _SafeStr_5626 = param3;
         _SafeStr_9522 = param4;
         _clientReceiveTime = getTimer();
         _SafeStr_7126 = param9;
         _SafeStr_7944 = param8;
         _SafeStr_5658 = param5;
         _senderName = param6;
         _SafeStr_7951 = param7;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get chatId() : int
      {
         return _SafeStr_10038;
      }
      
      public function get message() : _SafeCls_2676
      {
         return _SafeStr_5626;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_5626.type == 0 ? _SafeStr_5626.textValue : "";
      }
      
      public function get secondsSinceSent() : int
      {
         var _loc1_:int = (getTimer() - _clientReceiveTime) / 1000;
         return _SafeStr_9522 + _loc1_;
      }
      
      public function sentTimeStamp() : Number
      {
         return new Date().getTime() - secondsSinceSent * 1000;
      }
      
      public function prefixMessageWith(param1:String) : void
      {
         if(_SafeStr_5626.type == 0)
         {
            _SafeStr_5626 = _SafeCls_2676.text(param1 + "\n" + messageText);
         }
      }
      
      public function get awaitConfirmationId() : int
      {
         return _SafeStr_7126;
      }
      
      public function isAwaitingConfirmation() : Boolean
      {
         return _SafeStr_7126 != 0;
      }
      
      public function isConfirmed(param1:_SafeCls_2676, param2:String) : void
      {
         _SafeStr_7126 = 0;
         _SafeStr_5626 = param1;
         _SafeStr_7944 = param2;
      }
      
      public function get messageId() : String
      {
         return _SafeStr_7944;
      }
      
      public function get senderId() : int
      {
         return _SafeStr_5658;
      }
      
      public function get senderName() : String
      {
         return _senderName;
      }
      
      public function get senderFigure() : String
      {
         return _SafeStr_7951;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2676 = "_-4r"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_5658 = "_-E1q"
 * @identifier _SafeStr_7126 = "_-n19"
 * @identifier _SafeStr_7944 = "_-L2E"
 * @identifier _SafeStr_7951 = "_-RB"
 * @identifier _SafeStr_9522 = "_-z1n"
 * @identifier _SafeStr_10038 = "_-A2F"
 * @identifier _SafeStr_10731 = "_-D1Z"
 * @identifier _SafeStr_10756 = "_-qS"
 */
