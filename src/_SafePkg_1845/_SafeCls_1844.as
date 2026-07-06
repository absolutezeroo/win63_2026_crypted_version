package _SafePkg_1845
{
   import _SafePkg_2008._SafeCls_2172;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1844
   {
      
      private var _SafeStr_8232:String;
      
      private var _SafeStr_7667:String;
      
      private var _SafeStr_7622:_SafeCls_2107;
      
      public function _SafeCls_1844(param1:_SafeCls_2107)
      {
         super();
         _SafeStr_8232 = param1.searchCodeOriginal;
         _SafeStr_7667 = param1.filteringData;
         _SafeStr_7622 = param1;
      }
      
      public function get searchCodeOriginal() : String
      {
         return _SafeStr_8232;
      }
      
      public function get filteringData() : String
      {
         return _SafeStr_7667;
      }
      
      public function get resultSet() : _SafeCls_2107
      {
         return _SafeStr_7622;
      }
      
      public function findGuestRoom(param1:int) : _SafeCls_2172
      {
         if(_SafeStr_7622 != null)
         {
            return _SafeStr_7622.findGuestRoom(param1);
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1844 = "_-G2D"
 * @identifier _SafeCls_2107 = "_-22j"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_7622 = "_-o1P"
 * @identifier _SafeStr_7667 = "_-A1q"
 * @identifier _SafeStr_8232 = "_-2K"
 */
