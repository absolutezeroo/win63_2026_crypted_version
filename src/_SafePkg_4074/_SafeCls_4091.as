package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4091 implements IMessageParser
   {
      
      private var _SafeStr_4652:WiredUserPermanentVariablesList;
      
      public function _SafeCls_4091()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4652 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4652 = new WiredUserPermanentVariablesList(param1);
         return true;
      }
      
      public function get list() : WiredUserPermanentVariablesList
      {
         return _SafeStr_4652;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4091 = "_-v1c"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4652 = "_-W2w"
 */
