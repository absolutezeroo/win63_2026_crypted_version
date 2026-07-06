package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4261 implements IMessageParser
   {
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_4261()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4261 = "_-h3"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_7389 = "_-O2E"
 */
