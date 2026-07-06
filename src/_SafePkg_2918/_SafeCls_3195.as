package _SafePkg_2918
{
   import _SafePkg_1710._SafeCls_1709;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3195 implements IMessageParser
   {
      
      private var _SafeStr_7705:_SafeCls_1709;
      
      public function _SafeCls_3195()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7705 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7705 = _SafeCls_1709.fromFloodSensitivity(param1.readInteger());
         return true;
      }
      
      public function get chatSettings() : _SafeCls_1709
      {
         return _SafeStr_7705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1709 = "_-eF"
 * @identifier _SafeCls_3195 = "_-m1a"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_7705 = "_-U2x"
 */
