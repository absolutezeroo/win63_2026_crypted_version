package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3797 implements IMessageParser
   {
      
      public static const _SafeStr_11445:int = 6;
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_3797()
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
 * @identifier _SafeCls_3797 = "_-E1d"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_11445 = "_-D28"
 */
