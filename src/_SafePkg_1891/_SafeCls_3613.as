package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3613 implements IMessageParser
   {
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_10142:int;
      
      public function _SafeCls_3613()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_10142 = param1.readInteger();
         return true;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get supplementType() : int
      {
         return _SafeStr_10142;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3613 = "_-k1p"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_10142 = "_-a1A"
 */
