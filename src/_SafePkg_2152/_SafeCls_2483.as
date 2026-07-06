package _SafePkg_2152
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2483 implements IMessageParser
   {
      
      private var _SafeStr_7691:int;
      
      public function _SafeCls_2483()
      {
         super();
      }
      
      public function get minutesUntilClosing() : int
      {
         return _SafeStr_7691;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7691 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7691 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2483 = "_-jM"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_7691 = "_-vc"
 */
