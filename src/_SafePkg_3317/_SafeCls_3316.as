package _SafePkg_3317
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3316 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3459;
      
      public function _SafeCls_3316()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_3459();
         _SafeStr_4556.parse(param1);
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         return true;
      }
      
      public function cloneData() : _SafeCls_3459
      {
         return _SafeStr_4556 ? _SafeStr_4556.clone() : null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3316 = "_-od"
 * @identifier _SafeCls_3459 = "_-9k"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
