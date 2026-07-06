package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1765 implements IMessageParser
   {
      
      private var _SafeStr_5658:int;
      
      private var _SafeStr_5572:String;
      
      public function _SafeCls_1765()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_5658 = param1.readInteger();
         this._SafeStr_5572 = param1.readString();
         return true;
      }
      
      public function get senderId() : int
      {
         return this._SafeStr_5658;
      }
      
      public function get messageText() : String
      {
         return this._SafeStr_5572;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1765 = "_-Y2k"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_5572 = "_-X2t"
 * @identifier _SafeStr_5658 = "_-E1q"
 */
