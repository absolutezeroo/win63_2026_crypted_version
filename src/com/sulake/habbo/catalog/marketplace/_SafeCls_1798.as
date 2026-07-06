package com.sulake.habbo.catalog.marketplace
{
   public class _SafeCls_1798
   {
      
      public static const OPEN:int = 1;
      
      public static const SOLD:int = 2;
      
      public static const EXPIRED:int = 3;
      
      public function _SafeCls_1798()
      {
         super();
      }
      
      public static function isClearable(param1:int) : Boolean
      {
         return param1 == 2 || param1 == 3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1798 = "_-a1I"
 */
