package _SafePkg_2064
{
   import _SafePkg_2008._SafeCls_3958;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4032 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_3958;
      
      public function _SafeCls_4032()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_4556 = new _SafeCls_3958(param1);
         return true;
      }
      
      public function get data() : _SafeCls_3958
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3958 = "_-j1P"
 * @identifier _SafeCls_4032 = "_-h18"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
