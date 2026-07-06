package com.sulake.habbo.window.theme
{
   import com.sulake.core.window.theme.PropertyMap;
   
   public class Theme
   {
      
      public static const NONE:String = "None";
      
      public static const ICON:String = "Icon";
      
      public static const LEGACY_BORDER:String = "Legacy border";
      
      public static const VOLTER:String = "Volter";
      
      public static const UBUNTU:String = "Ubuntu";
      
      public static const MISC:String = "Misc";
      
      public static const ILLUMINA_LIGHT:String = "Illumina Light";
      
      public static const ILLUMINA_DARK:String = "Illumina Dark";
      
      private var _name:String;
      
      private var _SafeStr_9670:Boolean;
      
      private var _SafeStr_7771:uint;
      
      private var _SafeStr_8377:uint;
      
      private var _SafeStr_7189:PropertyMap;
      
      public function Theme(param1:String, param2:Boolean, param3:uint, param4:uint, param5:PropertyMap)
      {
         super();
         _name = param1;
         _SafeStr_9670 = param2;
         _SafeStr_7771 = param3;
         _SafeStr_8377 = param4;
         _SafeStr_7189 = param5;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get isReal() : Boolean
      {
         return _SafeStr_9670;
      }
      
      public function get baseStyle() : uint
      {
         return _SafeStr_7771;
      }
      
      public function get styleCount() : uint
      {
         return _SafeStr_8377;
      }
      
      public function get propertyDefaults() : PropertyMap
      {
         return _SafeStr_7189;
      }
      
      public function coversStyle(param1:uint) : Boolean
      {
         return param1 >= _SafeStr_7771 && param1 < _SafeStr_7771 + _SafeStr_8377;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7189 = "_-Q1C"
 * @identifier _SafeStr_7771 = "_-i1e"
 * @identifier _SafeStr_8377 = "_-38"
 * @identifier _SafeStr_9670 = "_-ZN"
 */
