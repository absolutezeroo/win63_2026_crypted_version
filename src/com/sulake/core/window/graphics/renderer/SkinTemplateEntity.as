package com.sulake.core.window.graphics.renderer
{
   import flash.geom.Rectangle;
   
   public class SkinTemplateEntity implements ISkinTemplateEntity
   {
      
      protected var _SafeStr_4872:uint;
      
      protected var _name:String;
      
      protected var _SafeStr_4778:String;
      
      protected var _SafeStr_7010:Rectangle;
      
      public function SkinTemplateEntity(param1:String, param2:String, param3:uint, param4:Rectangle)
      {
         super();
         _SafeStr_4872 = param3;
         _name = param1;
         _SafeStr_4778 = param2;
         _SafeStr_7010 = param4;
      }
      
      public function get id() : uint
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get region() : Rectangle
      {
         return _SafeStr_7010;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7010 = "_-Y2K"
 */
