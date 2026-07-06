package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3303
   {
      
      private var _groupId:int;
      
      private var _name:String;
      
      private var _description:String;
      
      private var _icon:String;
      
      private var _SafeStr_6191:int;
      
      private var _SafeStr_10187:int;
      
      private var _totalMessages:int;
      
      private var _SafeStr_5252:int;
      
      private var _SafeStr_6741:int;
      
      private var _SafeStr_6857:int;
      
      private var _SafeStr_6671:String;
      
      private var _SafeStr_6612:int;
      
      public function _SafeCls_3303()
      {
         super();
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : _SafeCls_3303
      {
         return fillFromMessage(new _SafeCls_3303(),param1);
      }
      
      internal static function fillFromMessage(param1:_SafeCls_3303, param2:IMessageDataWrapper) : _SafeCls_3303
      {
         param1._groupId = param2.readInteger();
         param1._name = param2.readString();
         param1._description = param2.readString();
         param1._icon = param2.readString();
         param1._SafeStr_6191 = param2.readInteger();
         param1._SafeStr_10187 = param2.readInteger();
         param1._totalMessages = param2.readInteger();
         param1._SafeStr_5252 = param2.readInteger();
         param1._SafeStr_6741 = param2.readInteger();
         param1._SafeStr_6857 = param2.readInteger();
         param1._SafeStr_6671 = param2.readString();
         param1._SafeStr_6612 = param2.readInteger();
         return param1;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get icon() : String
      {
         return _icon;
      }
      
      public function get totalThreads() : int
      {
         return _SafeStr_6191;
      }
      
      public function get leaderboardScore() : int
      {
         return _SafeStr_10187;
      }
      
      public function get totalMessages() : int
      {
         return _totalMessages;
      }
      
      public function get unreadMessages() : int
      {
         return _SafeStr_5252;
      }
      
      public function get lastMessageId() : int
      {
         return _SafeStr_6741;
      }
      
      public function get lastMessageAuthorId() : int
      {
         return _SafeStr_6857;
      }
      
      public function get lastMessageAuthorName() : String
      {
         return _SafeStr_6671;
      }
      
      public function get lastMessageTimeAsSecondsAgo() : int
      {
         return _SafeStr_6612;
      }
      
      public function updateFrom(param1:_SafeCls_3303) : void
      {
         _SafeStr_6191 = param1._SafeStr_6191;
         _totalMessages = param1._totalMessages;
         _SafeStr_5252 = param1._SafeStr_5252;
         _SafeStr_6857 = param1._SafeStr_6857;
         _SafeStr_6671 = param1._SafeStr_6671;
         _SafeStr_6741 = param1._SafeStr_6741;
         _SafeStr_6612 = param1._SafeStr_6612;
      }
      
      public function get lastReadMessageId() : int
      {
         return _totalMessages - _SafeStr_5252;
      }
      
      public function set lastReadMessageId(param1:int) : void
      {
         _SafeStr_5252 = _totalMessages - param1;
         if(_SafeStr_5252 < 0)
         {
            _SafeStr_5252 = 0;
         }
      }
      
      public function addNewThread(param1:_SafeCls_3284) : void
      {
         _SafeStr_6857 = param1.lastMessageAuthorId;
         _SafeStr_6671 = param1.lastMessageAuthorName;
         _SafeStr_6741 = param1.lastMessageId;
         _SafeStr_6612 = param1.lastMessageTimeAsSecondsAgo;
         _SafeStr_6191 = _SafeStr_6191 + 1;
         _totalMessages = _totalMessages + 1;
         _SafeStr_5252 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_5252 = "_-fP"
 * @identifier _SafeStr_6191 = "_-o1F"
 * @identifier _SafeStr_6612 = "_-Np"
 * @identifier _SafeStr_6671 = "_-71A"
 * @identifier _SafeStr_6741 = "_-U1c"
 * @identifier _SafeStr_6857 = "_-l1t"
 * @identifier _SafeStr_10187 = "_-e6"
 */
