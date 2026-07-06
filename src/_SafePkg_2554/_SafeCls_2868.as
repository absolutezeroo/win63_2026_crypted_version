package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2868 implements IMessageParser
   {
      
      private var _SafeStr_8272:_SafeCls_2577;
      
      private var _SafeStr_9394:Boolean;
      
      public function _SafeCls_2868()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8272 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8272 = new _SafeCls_2577(param1);
         _SafeStr_9394 = param1.readBoolean();
         return true;
      }
      
      public function get pet() : _SafeCls_2577
      {
         return _SafeStr_8272;
      }
      
      public function openInventory() : Boolean
      {
         return _SafeStr_9394;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_2868 = "_-Z1"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_8272 = "_-V2m"
 * @identifier _SafeStr_9394 = "_-K1f"
 */
