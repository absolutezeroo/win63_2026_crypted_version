package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4422 implements IMessageParser
   {
      
      private var _SafeStr_8106:int;
      
      public function _SafeCls_4422()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8106 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8106 = param1.readInteger();
         return true;
      }
      
      public function get timeToStageEnd() : int
      {
         return _SafeStr_8106;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4422 = "_-W1I"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_8106 = "_-O2M"
 */
