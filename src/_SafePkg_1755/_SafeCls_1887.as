package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_3241;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1887 implements IMessageParser
   {
      
      private var _SafeStr_10038:Number;
      
      private var _content:_SafeCls_3241;
      
      private var _SafeStr_9522:int;
      
      private var _SafeStr_7944:String;
      
      private var _SafeStr_10223:int;
      
      private var _SafeStr_5658:Number;
      
      private var _senderName:String;
      
      private var _SafeStr_7951:String;
      
      public function _SafeCls_1887()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10038 = param1.readInteger();
         this._content = _SafeCls_3241.parse(param1);
         this._SafeStr_9522 = param1.readInteger();
         this._SafeStr_7944 = param1.readString();
         this._SafeStr_10223 = param1.readInteger();
         this._SafeStr_5658 = param1.readInteger();
         this._senderName = param1.readString();
         this._SafeStr_7951 = param1.readString();
         return true;
      }
      
      public function get chatId() : Number
      {
         return this._SafeStr_10038;
      }
      
      public function get messageText() : String
      {
         return this._content != null ? this._content.messageText : "";
      }
      
      public function get secondsSinceSent() : int
      {
         return _SafeStr_9522;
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
      
      public function get messageId() : String
      {
         return _SafeStr_7944;
      }
      
      public function get confirmationId() : int
      {
         return _SafeStr_10223;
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1887 = "_-R2r"
 * @identifier _SafeCls_3241 = "_-01Z"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_5658 = "_-E1q"
 * @identifier _SafeStr_7944 = "_-L2E"
 * @identifier _SafeStr_7951 = "_-RB"
 * @identifier _SafeStr_9522 = "_-z1n"
 * @identifier _SafeStr_10038 = "_-A2F"
 * @identifier _SafeStr_10223 = "_-rH"
 */
