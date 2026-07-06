package _SafePkg_2102
{
   [SecureSWF(rename="true")]
   public class _SafeCls_3574
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_6597:String;
      
      private var _SafeStr_4597:int;
      
      public function _SafeCls_3574(param1:int, param2:String)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_6597 = param2;
         var _loc3_:Number = parseFloat(_SafeStr_6597);
         if(!isNaN(_loc3_))
         {
            _SafeStr_4597 = int(_SafeStr_6597);
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get itemData() : String
      {
         return _SafeStr_6597;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3574 = "_-I17"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6597 = "_-N1g"
 */
