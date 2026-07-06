package _SafePkg_1744
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3422 implements IMessageParser
   {
      
      private var _SafeStr_5497:Boolean = false;
      
      public function _SafeCls_3422()
      {
         super();
      }
      
      public function get isPlaying() : Boolean
      {
         return _SafeStr_5497;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5497 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5497 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3422 = "_-B2h"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_5497 = "_-O2q"
 */
