package _SafePkg_2975
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3784 implements IMessageParser
   {
      
      private var _SafeStr_4778:int;
      
      public function _SafeCls_3784()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4778 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4778 = param1.readInteger();
         return true;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3784 = "_-C2c"
 * @identifier _SafePkg_2975 = "_-F1t"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
