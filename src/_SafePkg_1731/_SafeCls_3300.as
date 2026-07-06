package _SafePkg_1731
{
   [SecureSWF(rename="true")]
   public class _SafeCls_3300
   {
      
      private var _SafeStr_8709:int;
      
      private var _badgeCode:String;
      
      private var _SafeStr_4788:int;
      
      private var _SafeStr_7592:int;
      
      public function _SafeCls_3300(param1:int, param2:String, param3:int, param4:int)
      {
         super();
         _SafeStr_8709 = param1;
         _badgeCode = param2;
         _SafeStr_4788 = param3;
         _SafeStr_7592 = param4;
      }
      
      public function get badgeIndex() : int
      {
         return _SafeStr_8709;
      }
      
      public function get slotIndex() : int
      {
         return _SafeStr_8709 - 1;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get ownerCount() : int
      {
         return _SafeStr_4788;
      }
      
      public function get badgeRarityId() : int
      {
         return _SafeStr_7592;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3300 = "_-R23"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4788 = "_-G2t"
 * @identifier _SafeStr_7592 = "_-tc"
 * @identifier _SafeStr_8709 = "_-W1Q"
 */
