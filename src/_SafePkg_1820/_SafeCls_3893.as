package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3893 implements IMessageParser
   {
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_3893()
      {
         super();
         _SafeStr_7389 = -1;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1.bytesAvailable)
         {
            _SafeStr_7389 = param1.readInteger();
         }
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
 * @identifier _SafeCls_3893 = "_-C2j"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_7389 = "_-O2E"
 */
