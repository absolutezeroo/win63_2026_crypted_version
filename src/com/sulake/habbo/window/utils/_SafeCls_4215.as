package com.sulake.habbo.window.utils
{
   public class _SafeCls_4215
   {
      
      public function _SafeCls_4215()
      {
         super();
      }
      
      public static function getUserCountColor(param1:int, param2:int) : uint
      {
         var _loc3_:int = 100 * (param1 / param2);
         if(_loc3_ >= 92)
         {
            return 4290917164;
         }
         if(_loc3_ >= 80)
         {
            return 4294947099;
         }
         if(_loc3_ >= 50)
         {
            return 4294947099;
         }
         if(param1 > 0)
         {
            return 4284723554;
         }
         return 4291545793;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4215 = "_-f1G"
 */
