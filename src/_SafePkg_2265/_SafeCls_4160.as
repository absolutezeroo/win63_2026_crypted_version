package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4160 implements IMessageParser
   {
      
      private var _SafeStr_7773:int;
      
      public function _SafeCls_4160()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7773 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7773 = param1.readInteger();
         return true;
      }
      
      public function get timeToNextState() : int
      {
         return _SafeStr_7773;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4160 = "_-122"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_7773 = "_-uC"
 */
