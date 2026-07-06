package com.sulake.habbo.avatar
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class AvatarImageBodyPartContainer
   {
      
      private var _SafeStr_4582:BitmapData;
      
      private var _regPoint:Point;
      
      private var _offset:Point = new Point(0,0);
      
      private var _SafeStr_9862:Boolean;
      
      private var _SafeStr_9054:Point;
      
      public function AvatarImageBodyPartContainer(param1:BitmapData, param2:Point, param3:Boolean, param4:Point = null)
      {
         super();
         _SafeStr_4582 = param1;
         _regPoint = param2;
         _SafeStr_9862 = param3;
         _SafeStr_9054 = param4;
         cleanPoints();
      }
      
      public function get isCacheable() : Boolean
      {
         return _SafeStr_9862;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4582)
         {
            _SafeStr_4582.dispose();
         }
         _SafeStr_4582 = null;
         _regPoint = null;
         _offset = null;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function get regPoint() : Point
      {
         return _regPoint.add(_offset);
      }
      
      public function set offset(param1:Point) : void
      {
         _offset = param1;
         cleanPoints();
      }
      
      public function get faceOffset() : Point
      {
         return _SafeStr_9054;
      }
      
      private function cleanPoints() : void
      {
         _regPoint.x = int(_regPoint.x);
         _regPoint.y = int(_regPoint.y);
         _offset.x = int(_offset.x);
         _offset.y = int(_offset.y);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_9054 = "_-m1h"
 * @identifier _SafeStr_9862 = "_-Zy"
 */
