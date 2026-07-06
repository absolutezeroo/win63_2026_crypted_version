package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3868 implements IMessageParser
   {
      
      private var _SafeStr_9096:Boolean;
      
      private var _SafeStr_8272:_SafeCls_2577;
      
      public function _SafeCls_3868()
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
         _SafeStr_8272 = new _SafeCls_2577(param1);
         return true;
      }
      
      public function get boughtAsGift() : Boolean
      {
         return _SafeStr_9096;
      }
      
      public function get pet() : _SafeCls_2577
      {
         return _SafeStr_8272;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_3868 = "_-M2x"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_8272 = "_-V2m"
 * @identifier _SafeStr_9096 = "_-bk"
 */
