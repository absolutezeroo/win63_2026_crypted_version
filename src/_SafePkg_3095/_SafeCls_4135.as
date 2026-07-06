package _SafePkg_3095
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4135 implements IMessageParser
   {
      
      private var _SafeStr_9096:Boolean;
      
      private var _SafeStr_4718:_SafeCls_3143;
      
      public function _SafeCls_4135()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9096 = param1.readBoolean();
         _SafeStr_4718 = new _SafeCls_3143(param1);
         return true;
      }
      
      public function get boughtAsGift() : Boolean
      {
         return _SafeStr_9096;
      }
      
      public function get item() : _SafeCls_3143
      {
         return _SafeStr_4718;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafeCls_4135 = "_-Sc"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_9096 = "_-bk"
 */
