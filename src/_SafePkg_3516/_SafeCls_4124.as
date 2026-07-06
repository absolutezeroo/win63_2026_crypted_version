package _SafePkg_3516
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4124 implements IMessageParser
   {
      
      private var _SafeStr_7256:Boolean;
      
      private var _SafeStr_6321:_SafeCls_3515;
      
      public function _SafeCls_4124()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7256 = param1.readBoolean();
         if(_SafeStr_7256)
         {
            _SafeStr_6321 = new _SafeCls_3515(param1);
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7256 = false;
         return true;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
      
      public function get productData() : _SafeCls_3515
      {
         return _SafeStr_6321;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3515 = "_-L2f"
 * @identifier _SafeCls_4124 = "_-bb"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_6321 = "_-AL"
 * @identifier _SafeStr_7256 = "_-xp"
 */
