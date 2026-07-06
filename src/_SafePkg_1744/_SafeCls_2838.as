package _SafePkg_1744
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2838 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_4717:int = 0;
      
      public function _SafeCls_2838()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_4717 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2838 = "_-N2Z"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_5971 = "_-E11"
 */
