package _SafePkg_2102
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data._SafeCls_1945;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3191
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4597:int = 0;
      
      private var _SafeStr_4556:IStuffData = new _SafeCls_1945();
      
      public function _SafeCls_3191(param1:int, param2:int, param3:IStuffData)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4597 = param2;
         _SafeStr_4556 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get data() : IStuffData
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1945 = "_-r6"
 * @identifier _SafeCls_3191 = "_-I1n"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4872 = "_-fR"
 */
