package com.sulake.habbo.room.object.visualization.room.rasterizer.animated
{
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class AnimationItem
   {
      
      private var _SafeStr_4555:Number = 0;
      
      private var _SafeStr_4557:Number = 0;
      
      private var _SafeStr_7052:Number = 0;
      
      private var _SafeStr_7302:Number = 0;
      
      private var _bitmapData:BitmapData = null;
      
      public function AnimationItem(param1:Number, param2:Number, param3:Number, param4:Number, param5:BitmapData)
      {
         super();
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
         _SafeStr_7052 = param3;
         _SafeStr_7302 = param4;
         if(isNaN(_SafeStr_4555))
         {
            _SafeStr_4555 = 0;
         }
         if(isNaN(_SafeStr_4557))
         {
            _SafeStr_4557 = 0;
         }
         if(isNaN(_SafeStr_7052))
         {
            _SafeStr_7052 = 0;
         }
         if(isNaN(_SafeStr_7302))
         {
            _SafeStr_7302 = 0;
         }
         _bitmapData = param5;
      }
      
      public function get bitmapData() : BitmapData
      {
         return _bitmapData;
      }
      
      public function dispose() : void
      {
         _bitmapData = null;
      }
      
      public function getPosition(param1:int, param2:int, param3:Number, param4:Number, param5:int) : Point
      {
         var _loc6_:Number = _SafeStr_4555;
         var _loc7_:Number = _SafeStr_4557;
         if(param3 > 0)
         {
            _loc6_ += _SafeStr_7052 / param3 * param5 / 1000;
         }
         if(param4 > 0)
         {
            _loc7_ += _SafeStr_7302 / param4 * param5 / 1000;
         }
         var _loc8_:int = _loc6_ % 1 * param1;
         var _loc9_:int = _loc7_ % 1 * param2;
         return new Point(_loc8_,_loc9_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_7052 = "_-e1m"
 * @identifier _SafeStr_7302 = "_-lc"
 */
