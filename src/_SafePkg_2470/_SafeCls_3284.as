package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3284
   {
      
      private var _SafeStr_4866:int;
      
      private var _SafeStr_9701:int;
      
      private var _SafeStr_8943:String;
      
      private var _SafeStr_9771:int;
      
      private var _header:String;
      
      private var _SafeStr_9124:int;
      
      private var _SafeStr_9737:int;
      
      private var _SafeStr_6741:int;
      
      private var _SafeStr_6857:int;
      
      private var _SafeStr_6671:String;
      
      private var _SafeStr_6612:int;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9572:int;
      
      private var _SafeStr_8965:String;
      
      private var _SafeStr_9907:int;
      
      private var _SafeStr_8952:Boolean;
      
      private var _SafeStr_8935:Boolean;
      
      public function _SafeCls_3284()
      {
         super();
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : _SafeCls_3284
      {
         var _loc2_:_SafeCls_3284 = new _SafeCls_3284();
         _loc2_.threadId = param1.readInteger();
         _loc2_.threadAuthorId = param1.readInteger();
         _loc2_.threadAuthorName = param1.readString();
         _loc2_.header = param1.readString();
         _loc2_.isSticky = param1.readBoolean();
         _loc2_.isLocked = param1.readBoolean();
         _loc2_.creationTimeAsSecondsAgo = param1.readInteger();
         _loc2_.nMessages = param1.readInteger();
         _loc2_.nUnreadMessages = param1.readInteger();
         _loc2_.lastMessageId = param1.readInteger();
         _loc2_.lastMessageAuthorId = param1.readInteger();
         _loc2_.lastMessageAuthorName = param1.readString();
         _loc2_.lastMessageTimeAsSecondsAgo = param1.readInteger();
         _loc2_.state = param1.readByte();
         _loc2_.adminId = param1.readInteger();
         _loc2_.adminName = param1.readString();
         _loc2_.adminOperationTimeAsSecondsAgo = param1.readInteger();
         return _loc2_;
      }
      
      public function get adminOperationTimeAsSecondsAgo() : int
      {
         return _SafeStr_9907;
      }
      
      public function set adminOperationTimeAsSecondsAgo(param1:int) : void
      {
         _SafeStr_9907 = param1;
      }
      
      public function get lastMessageTimeAsSecondsAgo() : int
      {
         return _SafeStr_6612;
      }
      
      public function set lastMessageTimeAsSecondsAgo(param1:int) : void
      {
         _SafeStr_6612 = param1;
      }
      
      public function get threadId() : int
      {
         return _SafeStr_4866;
      }
      
      public function set threadId(param1:int) : void
      {
         _SafeStr_4866 = param1;
      }
      
      public function get threadAuthorId() : int
      {
         return _SafeStr_9701;
      }
      
      public function set threadAuthorId(param1:int) : void
      {
         _SafeStr_9701 = param1;
      }
      
      public function get threadAuthorName() : String
      {
         return _SafeStr_8943;
      }
      
      public function set threadAuthorName(param1:String) : void
      {
         _SafeStr_8943 = param1;
      }
      
      public function get creationTimeAsSecondsAgo() : int
      {
         return _SafeStr_9771;
      }
      
      public function set creationTimeAsSecondsAgo(param1:int) : void
      {
         _SafeStr_9771 = param1;
      }
      
      public function get header() : String
      {
         return _header;
      }
      
      public function set header(param1:String) : void
      {
         _header = param1;
      }
      
      public function get lastMessageId() : int
      {
         return _SafeStr_6741;
      }
      
      public function set lastMessageId(param1:int) : void
      {
         _SafeStr_6741 = param1;
      }
      
      public function get lastMessageAuthorId() : int
      {
         return _SafeStr_6857;
      }
      
      public function set lastMessageAuthorId(param1:int) : void
      {
         _SafeStr_6857 = param1;
      }
      
      public function get lastMessageAuthorName() : String
      {
         return _SafeStr_6671;
      }
      
      public function set lastMessageAuthorName(param1:String) : void
      {
         _SafeStr_6671 = param1;
      }
      
      public function get nMessages() : int
      {
         return _SafeStr_9124;
      }
      
      public function set nMessages(param1:int) : void
      {
         _SafeStr_9124 = param1;
      }
      
      public function get nUnreadMessages() : int
      {
         return _SafeStr_9737;
      }
      
      public function set nUnreadMessages(param1:int) : void
      {
         _SafeStr_9737 = param1;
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
      
      public function get isSticky() : Boolean
      {
         return _SafeStr_8952;
      }
      
      public function set isSticky(param1:Boolean) : void
      {
         _SafeStr_8952 = param1;
      }
      
      public function get isLocked() : Boolean
      {
         return _SafeStr_8935;
      }
      
      public function set isLocked(param1:Boolean) : void
      {
         _SafeStr_8935 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_6612 = "_-Np"
 * @identifier _SafeStr_6671 = "_-71A"
 * @identifier _SafeStr_6741 = "_-U1c"
 * @identifier _SafeStr_6857 = "_-l1t"
 * @identifier _SafeStr_8935 = "_-N2w"
 * @identifier _SafeStr_8943 = "_-n1I"
 * @identifier _SafeStr_8952 = "_-eJ"
 * @identifier _SafeStr_8965 = "_-a2h"
 * @identifier _SafeStr_9124 = "_-J2x"
 * @identifier _SafeStr_9572 = "_-v1U"
 * @identifier _SafeStr_9701 = "_-rk"
 * @identifier _SafeStr_9737 = "_-K13"
 * @identifier _SafeStr_9771 = "_-Mq"
 * @identifier _SafeStr_9907 = "_-l1b"
 */
