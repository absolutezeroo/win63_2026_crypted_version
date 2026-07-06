package com.sulake.habbo.window.widgets
{
   [SecureSWF(rename="true")]
   public class _SafeCls_2676
   {
      
      public static const _SafeStr_4589:int = 0;
      
      public static const _SafeStr_10428:int = 1;
      
      private var _SafeStr_4778:int;
      
      private var _text:String;
      
      private var _SafeStr_6120:int;
      
      public function _SafeCls_2676(param1:int, param2:String = "", param3:int = 0)
      {
         super();
         _SafeStr_4778 = param1;
         _text = param2;
         _SafeStr_6120 = param3;
      }
      
      public static function text(param1:String) : _SafeCls_2676
      {
         return new _SafeCls_2676(0,param1);
      }
      
      public static function habbicon(param1:int) : _SafeCls_2676
      {
         return new _SafeCls_2676(1,"",param1);
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get textValue() : String
      {
         return _text;
      }
      
      public function get habbiconId() : int
      {
         return _SafeStr_6120;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2676 = "_-4r"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6120 = "_-75"
 * @identifier _SafeStr_10428 = "_-A7"
 */
