package com.sulake.core.utils
{
   public class Resources
   {
      
      private static var _resources:_SafeCls_481 = new _SafeCls_481();
      
      public function Resources()
      {
         super();
      }
      
      public static function _SafeStr_4547(param1:String) : Object
      {
         return _resources[param1];
      }
      
      public static function assign(param1:String, param2:Object) : Object
      {
         return _resources[param1] = param2;
      }
      
      public static function remove(param1:String) : Object
      {
         return _resources.remove(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4547 = "get"
 */
