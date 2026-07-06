package com.sulake.habbo.avatar.structure.figure
{
   public class FigurePart implements _SafeCls_2950
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_9168:int = -1;
      
      private var _SafeStr_8953:int;
      
      private var _index:int;
      
      private var _SafeStr_9549:int = -1;
      
      public function FigurePart(param1:XML)
      {
         super();
         _SafeStr_4872 = parseInt(param1.@id);
         _SafeStr_4778 = String(param1.@type);
         _index = parseInt(param1.@index);
         _SafeStr_8953 = parseInt(param1.@colorindex);
         var _loc2_:String = param1.@palettemapid;
         if(_loc2_ != "")
         {
            _SafeStr_9549 = int(_loc2_);
         }
         var _loc3_:String = param1.@breed;
         if(_loc3_ != "")
         {
            _SafeStr_9168 = int(_loc3_);
         }
      }
      
      public function dispose() : void
      {
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get breed() : int
      {
         return _SafeStr_9168;
      }
      
      public function get colorLayerIndex() : int
      {
         return _SafeStr_8953;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get paletteMap() : int
      {
         return _SafeStr_9549;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2950 = "_-x1X"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_8953 = "_-j9"
 * @identifier _SafeStr_9168 = "_-W2U"
 * @identifier _SafeStr_9549 = "_-72h"
 */
