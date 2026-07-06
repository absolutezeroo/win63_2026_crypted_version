package _SafePkg_2918
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4260 implements IMessageParser
   {
      
      private var _SafeStr_10119:int = 0;
      
      public function _SafeCls_4260()
      {
         super();
      }
      
      public function get secondsRemaining() : int
      {
         return _SafeStr_10119;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_10119 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4260 = "_-P13"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_10119 = "_-oY"
 */
