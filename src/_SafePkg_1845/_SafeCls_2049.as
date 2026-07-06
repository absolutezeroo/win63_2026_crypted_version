package _SafePkg_1845
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2049
   {
      
      private var _SafeStr_4872:int;
      
      private var _searchCode:String;
      
      private var _SafeStr_4691:String;
      
      private var _localization:String;
      
      public function _SafeCls_2049(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4872 = param1.readInteger();
         _searchCode = param1.readString();
         _SafeStr_4691 = param1.readString();
         _localization = param1.readString();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get searchCode() : String
      {
         return _searchCode;
      }
      
      public function get filter() : String
      {
         return _SafeStr_4691;
      }
      
      public function get localization() : String
      {
         return _localization;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2049 = "_-YH"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_4691 = "_-bS"
 * @identifier _SafeStr_4872 = "_-fR"
 */
