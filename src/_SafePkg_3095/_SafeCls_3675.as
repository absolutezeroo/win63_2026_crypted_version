package _SafePkg_3095
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3675 implements IMessageParser
   {
      
      private var _SafeStr_4718:_SafeCls_3143;
      
      private var _SafeStr_9394:Boolean;
      
      public function _SafeCls_3675()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4718 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4718 = new _SafeCls_3143(param1);
         _SafeStr_9394 = param1.readBoolean();
         return true;
      }
      
      public function get item() : _SafeCls_3143
      {
         return _SafeStr_4718;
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
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafeCls_3675 = "_-C20"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_9394 = "_-K1f"
 */
