package _SafePkg_2102
{
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2821
   {
      
      public static const _SafeStr_11173:String = "mv";
      
      public static const _SafeStr_11386:String = "sld";
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4725:Vector3d;
      
      private var _SafeStr_4743:Vector3d;
      
      private var _SafeStr_8012:String;
      
      private var _SafeStr_4662:Boolean = false;
      
      public function _SafeCls_2821(param1:int, param2:Vector3d, param3:Vector3d, param4:String = null)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4725 = param2;
         _SafeStr_4743 = param3;
         _SafeStr_8012 = param4;
      }
      
      public function setReadOnly() : void
      {
         _SafeStr_4662 = true;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get loc() : Vector3d
      {
         return _SafeStr_4725;
      }
      
      public function set loc(param1:Vector3d) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4725 = param1;
         }
      }
      
      public function get target() : Vector3d
      {
         return _SafeStr_4743;
      }
      
      public function set target(param1:Vector3d) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_4743 = param1;
         }
      }
      
      public function get moveType() : String
      {
         return _SafeStr_8012;
      }
      
      public function set moveType(param1:String) : void
      {
         if(!_SafeStr_4662)
         {
            _SafeStr_8012 = param1;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2821 = "_-m4"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafeStr_4662 = "_-C2Y"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8012 = "_-J2d"
 * @identifier _SafeStr_11173 = "_-Z23"
 * @identifier _SafeStr_11386 = "_-q1n"
 */
