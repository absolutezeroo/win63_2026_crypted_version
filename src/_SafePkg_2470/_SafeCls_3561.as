package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3561
   {
      
      private var _groupId:int;
      
      private var _SafeStr_7387:int;
      
      private var _SafeStr_9709:int;
      
      private var _SafeStr_9377:int;
      
      private var _SafeStr_4866:int;
      
      private var _creationTime:int;
      
      private var _SafeStr_5572:String;
      
      private var _SafeStr_8910:String;
      
      private var _SafeStr_10036:String;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9572:int;
      
      private var _SafeStr_8965:String;
      
      private var _SafeStr_10050:int;
      
      private var _SafeStr_6968:int;
      
      public function _SafeCls_3561()
      {
         super();
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : _SafeCls_3561
      {
         var _loc2_:_SafeCls_3561 = new _SafeCls_3561();
         _loc2_.messageId = param1.readInteger();
         _loc2_.messageIndex = param1.readInteger();
         _loc2_.authorId = param1.readInteger();
         _loc2_.authorName = param1.readString();
         _loc2_.authorFigure = param1.readString();
         _loc2_.creationTimeAsSecondsAgo = param1.readInteger();
         _loc2_.messageText = param1.readString();
         _loc2_.state = param1.readByte();
         _loc2_.adminId = param1.readInteger();
         _loc2_.adminName = param1.readString();
         _loc2_.adminOperationTimeAsSeccondsAgo = param1.readInteger();
         _loc2_.authorPostCount = param1.readInteger();
         return _loc2_;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function set state(param1:int) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function get adminId() : int
      {
         return _SafeStr_9572;
      }
      
      public function set adminId(param1:int) : void
      {
         _SafeStr_9572 = param1;
      }
      
      public function get adminName() : String
      {
         return _SafeStr_8965;
      }
      
      public function set adminName(param1:String) : void
      {
         _SafeStr_8965 = param1;
      }
      
      public function get adminOperationTimeAsSeccondsAgo() : int
      {
         return _SafeStr_10050;
      }
      
      public function set adminOperationTimeAsSeccondsAgo(param1:int) : void
      {
         _SafeStr_10050 = param1;
      }
      
      public function get MessageId() : int
      {
         return _SafeStr_7387;
      }
      
      public function set MessageId(param1:int) : void
      {
         _SafeStr_7387 = param1;
      }
      
      public function get creationTime() : int
      {
         return _creationTime;
      }
      
      public function set creationTime(param1:int) : void
      {
         _creationTime = param1;
      }
      
      public function get authorName() : String
      {
         return _SafeStr_8910;
      }
      
      public function set authorName(param1:String) : void
      {
         _SafeStr_8910 = param1;
      }
      
      public function get authorFigure() : String
      {
         return _SafeStr_10036;
      }
      
      public function set authorFigure(param1:String) : void
      {
         _SafeStr_10036 = param1;
      }
      
      public function get threadId() : int
      {
         return _SafeStr_4866;
      }
      
      public function set threadId(param1:int) : void
      {
         _SafeStr_4866 = param1;
      }
      
      public function get messageId() : int
      {
         return _SafeStr_7387;
      }
      
      public function set messageId(param1:int) : void
      {
         _SafeStr_7387 = param1;
      }
      
      public function get messageIndex() : int
      {
         return _SafeStr_9709;
      }
      
      public function set messageIndex(param1:int) : void
      {
         _SafeStr_9709 = param1;
      }
      
      public function set groupID(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get authorId() : int
      {
         return _SafeStr_9377;
      }
      
      public function set authorId(param1:int) : void
      {
         _SafeStr_9377 = param1;
      }
      
      public function get creationTimeAsSecondsAgo() : int
      {
         return _creationTime;
      }
      
      public function set creationTimeAsSecondsAgo(param1:int) : void
      {
         _creationTime = param1;
      }
      
      public function get messageText() : String
      {
         return _SafeStr_5572;
      }
      
      public function set messageText(param1:String) : void
      {
         _SafeStr_5572 = param1;
      }
      
      public function get authorPostCount() : int
      {
         return _SafeStr_6968;
      }
      
      public function set authorPostCount(param1:int) : void
      {
         _SafeStr_6968 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_5572 = "_-X2t"
 * @identifier _SafeStr_6968 = "_-O2x"
 * @identifier _SafeStr_7387 = "_-72g"
 * @identifier _SafeStr_8910 = "_-Jx"
 * @identifier _SafeStr_8965 = "_-a2h"
 * @identifier _SafeStr_9377 = "_-a2V"
 * @identifier _SafeStr_9572 = "_-v1U"
 * @identifier _SafeStr_9709 = "_-92o"
 * @identifier _SafeStr_10036 = "_-pL"
 * @identifier _SafeStr_10050 = "_-91N"
 */
