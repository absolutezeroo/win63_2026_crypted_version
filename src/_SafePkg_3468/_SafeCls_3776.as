package _SafePkg_3468
{
   [SecureSWF(rename="true")]
   public class _SafeCls_3776
   {
      
      private var _SafeStr_8286:int;
      
      private var _SafeStr_6986:int;
      
      private var _amount:int;
      
      private var _productCode:String;
      
      public function _SafeCls_3776(param1:int, param2:int, param3:int, param4:String)
      {
         super();
         _SafeStr_8286 = param1;
         _SafeStr_6986 = param2;
         _amount = param3;
         _productCode = param4;
      }
      
      public function get rewardCategory() : int
      {
         return _SafeStr_8286;
      }
      
      public function get rewardType() : int
      {
         return _SafeStr_6986;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3776 = "_-U19"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafeStr_6986 = "_-4a"
 * @identifier _SafeStr_8286 = "_-JD"
 */
