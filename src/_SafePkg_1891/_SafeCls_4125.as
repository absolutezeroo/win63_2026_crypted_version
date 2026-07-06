package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4125 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_10132:int = 0;
      
      public function _SafeCls_4125()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_10132 = param1.readInteger();
         return true;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get respectTotal() : int
      {
         return _SafeStr_10132;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4125 = "_-V2J"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_10132 = "_-C7"
 */
