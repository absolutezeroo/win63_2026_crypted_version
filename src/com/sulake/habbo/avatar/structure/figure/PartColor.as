package com.sulake.habbo.avatar.structure.figure
{
   import flash.geom.ColorTransform;
   
   public class PartColor implements IPartColor
   {
      
      private var _SafeStr_4872:int;
      
      private var _index:int;
      
      private var _SafeStr_8008:int;
      
      private var _SafeStr_8958:Boolean = false;
      
      private var _SafeStr_7377:uint;
      
      private var _r:uint;
      
      private var _g:uint;
      
      private var _b:uint;
      
      private var _SafeStr_8752:Number;
      
      private var _SafeStr_8642:Number;
      
      private var _SafeStr_8738:Number;
      
      private var _SafeStr_5114:ColorTransform;
      
      public function PartColor(param1:XML)
      {
         super();
         _SafeStr_4872 = parseInt(param1.@id);
         _index = parseInt(param1.@index);
         _SafeStr_8008 = parseInt(param1.@club);
         _SafeStr_8958 = Boolean(parseInt(param1.@selectable));
         var _loc2_:String = param1.text();
         _SafeStr_7377 = parseInt(_loc2_,16);
         _r = _SafeStr_7377 >> 16 & 0xFF;
         _g = _SafeStr_7377 >> 8 & 0xFF;
         _b = _SafeStr_7377 >> 0 & 0xFF;
         _SafeStr_8752 = _r / 255 * 1;
         _SafeStr_8642 = _g / 255 * 1;
         _SafeStr_8738 = _b / 255 * 1;
         _SafeStr_5114 = new ColorTransform(_SafeStr_8752,_SafeStr_8642,_SafeStr_8738);
      }
      
      public function get colorTransform() : ColorTransform
      {
         return _SafeStr_5114;
      }
      
      public function get redMultiplier() : Number
      {
         return _SafeStr_8752;
      }
      
      public function get greenMultiplier() : Number
      {
         return _SafeStr_8642;
      }
      
      public function get blueMultiplier() : Number
      {
         return _SafeStr_8738;
      }
      
      public function get rgb() : uint
      {
         return _SafeStr_7377;
      }
      
      public function get r() : uint
      {
         return _r;
      }
      
      public function get g() : uint
      {
         return _g;
      }
      
      public function get b() : uint
      {
         return _b;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get index() : int
      {
         return _index;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get isSelectable() : Boolean
      {
         return _SafeStr_8958;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5114 = "_-eC"
 * @identifier _SafeStr_7377 = "_-41v"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8642 = "_-52m"
 * @identifier _SafeStr_8738 = "_-q1m"
 * @identifier _SafeStr_8752 = "_-M4"
 * @identifier _SafeStr_8958 = "_-51h"
 */
