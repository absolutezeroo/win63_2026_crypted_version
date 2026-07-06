package com.sulake.habbo.avatar.structure.figure
{
   import flash.utils.Dictionary;
   
   public class Palette implements _SafeCls_2283
   {
      
      private var _SafeStr_4872:int;
      
      private var _colors:Dictionary;
      
      public function Palette(param1:XML)
      {
         super();
         _SafeStr_4872 = parseInt(param1.@id);
         _colors = new Dictionary();
         append(param1);
      }
      
      public function append(param1:XML) : void
      {
         for each(var _loc2_ in param1.color)
         {
            _colors[String(_loc2_.@id)] = new PartColor(_loc2_);
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function getColor(param1:int) : IPartColor
      {
         return _colors[String(param1)];
      }
      
      public function get colors() : Dictionary
      {
         return _colors;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2283 = "_-AC"
 * @identifier _SafeStr_4872 = "_-fR"
 */
