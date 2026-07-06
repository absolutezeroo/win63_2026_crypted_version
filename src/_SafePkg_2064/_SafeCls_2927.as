package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_3603;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2927 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3603;
      
      public function _SafeCls_2927()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_3603(param1);
         return true;
      }
      
      public function get data() : _SafeCls_3603
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2927 = "_-82U"
 * @identifier _SafeCls_3603 = "_-32j"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
