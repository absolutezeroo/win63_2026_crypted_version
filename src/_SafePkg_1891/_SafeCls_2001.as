package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2001 implements IMessageParser
   {
      
      public static const _SafeStr_10909:int = 0;
      
      public static const _SafeStr_11059:int = 1;
      
      private var _status:int;
      
      public function _SafeCls_2001()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _status = param1.readInteger();
         return true;
      }
      
      public function get status() : int
      {
         return _status;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2001 = "_-dc"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_10909 = "_-9e"
 * @identifier _SafeStr_11059 = "_-g1E"
 */
