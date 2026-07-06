package com.sulake.habbo.avatar.geometry
{
   public class Node3D
   {
      
      private var _SafeStr_5184:Vector3D;
      
      private var _SafeStr_8153:Vector3D = new Vector3D();
      
      private var _SafeStr_8898:Boolean = false;
      
      public function Node3D(param1:Number, param2:Number, param3:Number)
      {
         super();
         _SafeStr_5184 = new Vector3D(param1,param2,param3);
         if(param1 != 0 || param2 != 0 || param3 != 0)
         {
            _SafeStr_8898 = true;
         }
      }
      
      public function get location() : Vector3D
      {
         return _SafeStr_5184;
      }
      
      public function get transformedLocation() : Vector3D
      {
         return _SafeStr_8153;
      }
      
      public function applyTransform(param1:Matrix4x4) : void
      {
         if(_SafeStr_8898)
         {
            _SafeStr_8153 = param1.vectorMultiplication(_SafeStr_5184);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_8153 = "_-NM"
 * @identifier _SafeStr_8898 = "_-hz"
 */
