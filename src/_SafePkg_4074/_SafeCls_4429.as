package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4429 implements IMessageParser
   {
      
      private var _SafeStr_4734:WiredUserVariablesPage;
      
      public function _SafeCls_4429()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4734 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4734 = new WiredUserVariablesPage(param1);
         return true;
      }
      
      public function get page() : WiredUserVariablesPage
      {
         return _SafeStr_4734;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4429 = "_-j6"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4734 = "_-02O"
 */
