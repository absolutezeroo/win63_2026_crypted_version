package com.sulake.habbo.avatar.enum
{
   public class _SafeCls_1943
   {
      
      public static const _SafeStr_11087:uint = 0;
      
      public static const _SafeStr_11192:uint = 1;
      
      public static const BOT_EDITOR:uint = 2;
      
      public static const DEV_TOOL_EDITOR:uint = 3;
      
      public function _SafeCls_1943()
      {
         super();
      }
      
      public static function isDevelopmentEditor(param1:int) : Boolean
      {
         return param1 == 2 || param1 == 2 || param1 == 3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1943 = "_-U"
 * @identifier _SafeStr_11087 = "_-T1M"
 * @identifier _SafeStr_11192 = "_-W1V"
 */
