package _SafePkg_2102
{
   [SecureSWF(rename="true")]
   public class _SafeCls_2750
   {
      
      private var _SafeStr_7459:String;
      
      private var _SafeStr_5922:String;
      
      public function _SafeCls_2750(param1:String, param2:String)
      {
         super();
         _SafeStr_7459 = param1;
         _SafeStr_5922 = param2;
      }
      
      public function get actionType() : String
      {
         return _SafeStr_7459;
      }
      
      public function get actionParameter() : String
      {
         return _SafeStr_5922;
      }
      
      public function toString() : String
      {
         return _SafeStr_7459 + ":" + _SafeStr_5922;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2750 = "_-hg"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_5922 = "_-dq"
 * @identifier _SafeStr_7459 = "_-Z20"
 */
