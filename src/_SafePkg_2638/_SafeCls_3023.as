package _SafePkg_2638
{
   import _SafePkg_2411._SafeCls_3764;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3023 implements IMessageParser
   {
      
      private var _SafeStr_4628:_SafeCls_3764;
      
      public function _SafeCls_3023()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4628 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4628 = new _SafeCls_3764(param1);
         return true;
      }
      
      public function get achievement() : _SafeCls_3764
      {
         return _SafeStr_4628;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3023 = "_-p1z"
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafeStr_4628 = "_-R2H"
 */
