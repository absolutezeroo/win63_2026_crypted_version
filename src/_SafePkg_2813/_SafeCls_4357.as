package _SafePkg_2813
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4357
   {
      
      private var _SafeStr_4645:String;
      
      private var _figureString:String;
      
      public function _SafeCls_4357(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4645 = param1.readString();
         _figureString = param1.readString();
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get figureString() : String
      {
         return _figureString;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4357 = "_-a2f"
 * @identifier _SafePkg_2813 = "_-02V"
 * @identifier _SafeStr_4645 = "_-E1j"
 */
