package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3273
   {
      
      private var _SafeStr_5658:Number;
      
      private var _senderName:String;
      
      private var _SafeStr_7951:String;
      
      private var _content:_SafeCls_3241;
      
      private var _SafeStr_9522:int;
      
      private var _SafeStr_7944:String;
      
      public function _SafeCls_3273(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_5658 = param1.readInteger();
         _senderName = param1.readString();
         _SafeStr_7951 = param1.readString();
         _content = _SafeCls_3241.parse(param1);
         _SafeStr_9522 = param1.readInteger();
         _SafeStr_7944 = param1.readString();
      }
      
      public function get senderId() : Number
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
      
      public function get message() : String
      {
         return _content != null ? _content.messageText : "";
      }
      
      public function get messageType() : int
      {
         return _content != null ? _content.messageType : 0;
      }
      
      public function get habbiconId() : int
      {
         return _content != null ? _content.habbiconId : 0;
      }
      
      public function get content() : _SafeCls_3241
      {
         return _content;
      }
      
      public function get secondsSinceSent() : int
      {
         return _SafeStr_9522;
      }
      
      public function get messageId() : String
      {
         return _SafeStr_7944;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3241 = "_-01Z"
 * @identifier _SafeCls_3273 = "_-36"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_5658 = "_-E1q"
 * @identifier _SafeStr_7944 = "_-L2E"
 * @identifier _SafeStr_7951 = "_-RB"
 * @identifier _SafeStr_9522 = "_-z1n"
 */
