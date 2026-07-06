package _SafePkg_1891
{
   import _SafePkg_1731._SafeCls_1983;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3499 implements IMessageParser
   {
      
      private var _SafeStr_8144:int;
      
      private var _SafeStr_4556:_SafeCls_1983;
      
      public function _SafeCls_3499()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8144 = param1.readInteger();
         _SafeStr_4556 = new _SafeCls_1983(param1);
         return true;
      }
      
      public function get guildId() : int
      {
         return _SafeStr_8144;
      }
      
      public function get data() : _SafeCls_1983
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafeCls_3499 = "_-g14"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_8144 = "_-HP"
 */
