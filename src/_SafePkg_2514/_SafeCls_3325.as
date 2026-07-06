package _SafePkg_2514
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3325 implements IMessageParser
   {
      
      private var _SafeStr_7108:int;
      
      public function _SafeCls_3325()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7108 = param1.readInteger();
         return true;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get stripId() : int
      {
         return _SafeStr_7108;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3325 = "_-8m"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_7108 = "_-Q9"
 */
