package _SafePkg_4026
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4191 implements IMessageParser
   {
      
      private var _SafeStr_4734:WiredLogPage;
      
      public function _SafeCls_4191()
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
         _SafeStr_4734 = new WiredLogPage(param1);
         return true;
      }
      
      public function get page() : WiredLogPage
      {
         return _SafeStr_4734;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4191 = "_-62r"
 * @identifier _SafePkg_4026 = "_-Am"
 * @identifier _SafeStr_4734 = "_-02O"
 */
