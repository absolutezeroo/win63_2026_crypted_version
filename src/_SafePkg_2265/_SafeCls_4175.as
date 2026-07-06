package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4175 implements IMessageParser
   {
      
      private var _SafeStr_5971:int;
      
      private var _chatMessage:String;
      
      public function _SafeCls_4175()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = -1;
         _chatMessage = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5971 = param1.readInteger();
         _chatMessage = param1.readString();
         return true;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get chatMessage() : String
      {
         return _chatMessage;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4175 = "_-32J"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_5971 = "_-E11"
 */
