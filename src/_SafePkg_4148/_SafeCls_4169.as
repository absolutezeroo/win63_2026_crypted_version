package _SafePkg_4148
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4169 implements IMessageParser
   {
      
      private var _SafeStr_8250:int;
      
      private var _SafeStr_9650:int;
      
      private var _SafeStr_7714:int;
      
      public function _SafeCls_4169()
      {
         super();
      }
      
      public function get phoneStatusCode() : int
      {
         return _SafeStr_8250;
      }
      
      public function get collectionStatusCode() : int
      {
         return _SafeStr_9650;
      }
      
      public function get millisecondsToAllowProcessReset() : int
      {
         return _SafeStr_7714;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8250 = -1;
         _SafeStr_7714 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8250 = param1.readInteger();
         _SafeStr_9650 = param1.readInteger();
         _SafeStr_7714 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4169 = "_-L21"
 * @identifier _SafePkg_4148 = "_-am"
 * @identifier _SafeStr_7714 = "_-Ox"
 * @identifier _SafeStr_8250 = "_-Bq"
 * @identifier _SafeStr_9650 = "_-X1a"
 */
