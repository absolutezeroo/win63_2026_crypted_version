package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2762 implements IMessageParser
   {
      
      private var _SafeStr_7207:int = -1;
      
      public function _SafeCls_2762()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7207 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7207 = param1.readInteger();
         return true;
      }
      
      public function get effectId() : int
      {
         return _SafeStr_7207;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2762 = "_-22n"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7207 = "_-S1O"
 */
