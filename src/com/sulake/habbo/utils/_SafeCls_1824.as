package com.sulake.habbo.utils
{
   public class _SafeCls_1824
   {
      
      private static const MAX_CLUB_FURNI_ID:int = 2147483647;
      
      private static const _SafeStr_10607:int = 2147418112;
      
      private static const MAX_TEMP_FURNI_ID:int = 2147418111;
      
      private static const _SafeStr_10974:int = 2147401728;
      
      private static const MAX_NORMAL_FURNI_ID:int = 2147401727;
      
      public function _SafeCls_1824()
      {
         super();
      }
      
      public static function isBuilderClubId(param1:int) : Boolean
      {
         return param1 >= 2147418112 && param1 <= 2147483647;
      }
      
      public static function isTempId(param1:int) : Boolean
      {
         return param1 >= 2147401728 && param1 <= 2147418111;
      }
      
      public static function isNormalId(param1:int) : Boolean
      {
         return param1 <= 2147401727;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1824 = "_-Q1B"
 * @identifier _SafeStr_10607 = "_-Z1P"
 * @identifier _SafeStr_10974 = "_-Y23"
 */
