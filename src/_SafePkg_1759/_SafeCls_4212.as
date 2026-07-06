package _SafePkg_1759
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4212
   {
      
      private var _SafeStr_8125:int;
      
      private var _figureString:String;
      
      private var _SafeStr_4645:String;
      
      public function _SafeCls_4212(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8125 = param1.readInteger();
         _figureString = param1.readString();
         _SafeStr_4645 = param1.readString();
      }
      
      public function get slotId() : int
      {
         return _SafeStr_8125;
      }
      
      public function get figureString() : String
      {
         return _figureString;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4212 = "_-024"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_8125 = "_-1F"
 */
