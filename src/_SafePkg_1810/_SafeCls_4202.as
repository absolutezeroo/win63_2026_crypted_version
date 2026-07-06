package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4202 implements IMessageParser
   {
      
      private var _SafeStr_5833:Boolean;
      
      public function _SafeCls_4202()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5833 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5833 = param1.readBoolean();
         return true;
      }
      
      public function get enabled() : Boolean
      {
         return _SafeStr_5833;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4202 = "_-M2m"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_5833 = "_-nt"
 */
