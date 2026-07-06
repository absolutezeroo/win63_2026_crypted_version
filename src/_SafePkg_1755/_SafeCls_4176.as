package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4176 implements IMessageParser
   {
      
      private var _SafeStr_7256:Boolean;
      
      public function _SafeCls_4176()
      {
         super();
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
      
      public function flush() : Boolean
      {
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
 * @identifier _SafeCls_4176 = "_-qZ"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_7256 = "_-xp"
 */
