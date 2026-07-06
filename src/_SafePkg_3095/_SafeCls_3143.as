package _SafePkg_3095
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3143
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_7860:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_5551:String;
      
      public function _SafeCls_3143(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readInteger();
         _name = param1.readString();
         _SafeStr_7860 = param1.readString();
         _SafeStr_4645 = param1.readString();
         _SafeStr_5551 = param1.readString();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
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
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7860 = "_-i6"
 */
