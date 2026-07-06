package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2792 implements IMessageParser
   {
      
      private var _SafeStr_7635:int;
      
      public function _SafeCls_2792()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7635 = param1.readInteger();
         return true;
      }
      
      public function get noobnessLevel() : int
      {
         return _SafeStr_7635;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2792 = "_-s6"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_7635 = "_-lx"
 */
