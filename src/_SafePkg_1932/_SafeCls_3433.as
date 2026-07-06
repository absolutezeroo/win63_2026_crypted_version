package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3433 implements IMessageParser
   {
      
      private var _SafeStr_7256:Boolean;
      
      public function _SafeCls_3433()
      {
         super();
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7256 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7256 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3433 = "_-n3"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_7256 = "_-xp"
 */
