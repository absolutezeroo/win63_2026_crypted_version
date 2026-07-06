package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2714 implements IMessageParser
   {
      
      private var _SafeStr_8144:int;
      
      private var _SafeStr_5971:int;
      
      public function _SafeCls_2714()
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
         _SafeStr_5971 = param1.readInteger();
         return true;
      }
      
      public function get guildId() : int
      {
         return _SafeStr_8144;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2714 = "_-f1E"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_8144 = "_-HP"
 */
