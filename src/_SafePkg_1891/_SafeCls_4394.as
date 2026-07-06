package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4394 implements IMessageParser
   {
      
      private var _SafeStr_5699:int;
      
      private var _SafeStr_9642:int;
      
      public function _SafeCls_4394()
      {
         super();
         _SafeStr_5699 = -1;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readInteger();
         _SafeStr_9642 = param1.readInteger();
         return true;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function get ignoredUserId() : int
      {
         return _SafeStr_9642;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4394 = "_-ln"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_9642 = "_-gI"
 */
