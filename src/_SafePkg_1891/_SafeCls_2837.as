package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2837 implements IMessageParser
   {
      
      private var _SafeStr_8144:int;
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_2837()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8144 = param1.readInteger();
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
      
      public function get guildId() : int
      {
         return _SafeStr_8144;
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2837 = "_-dG"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_8144 = "_-HP"
 */
