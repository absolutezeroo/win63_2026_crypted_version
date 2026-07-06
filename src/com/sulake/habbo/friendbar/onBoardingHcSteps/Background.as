package com.sulake.habbo.friendbar.onBoardingHcSteps
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   
   public class Background extends Sprite implements _SafeCls_47
   {
      
      private static const background_tiles_png:Class = _SafeCls_4502;
      
      private var _SafeStr_8905:BitmapData;
      
      private var _SafeStr_5769:Boolean;
      
      private var _lines:Sprite;
      
      public function Background()
      {
         super();
         addEventListener("addedToStage",onAddedToStage);
         addEventListener("removedFromStage",onRemovedFromStage);
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         while(numChildren > 0)
         {
            removeChildAt(0);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
      }
      
      protected function onAddedToStage(param1:Event) : void
      {
         _lines = new Sprite();
         var _loc2_:Bitmap = new background_tiles_png();
         _SafeStr_8905 = _loc2_.bitmapData;
         addChild(_lines);
         resize();
      }
      
      protected function stageChangeResize(param1:Event) : void
      {
         resize();
      }
      
      public function resize() : void
      {
         var _loc2_:String = null;
         var _loc5_:Array = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc1_:Matrix = null;
         var _loc6_:String = null;
         if(stage)
         {
            _loc2_ = "linear";
            _loc5_ = [809599,801381];
            _loc3_ = [1,1];
            _loc4_ = [127,255];
            _loc1_ = new Matrix();
            _loc1_.createGradientBox(50,100,0,0,0);
            _loc1_.rotate(3.141592653589793 / 2);
            _loc1_.scale(stage.stageWidth / 50,stage.stageHeight / 100);
            _loc6_ = "pad";
            graphics.beginGradientFill(_loc2_,_loc5_,_loc3_,_loc4_,_loc1_,_loc6_);
            graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
            if(_lines != null)
            {
               _lines.graphics.clear();
               _lines.graphics.beginBitmapFill(_SafeStr_8905);
               _lines.graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
               _lines.graphics.endFill();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_4502 = "hitchTile_png$700d3bdb69a3ecf3439bcd4c725bc255-1569410038"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_8905 = "_-Q2w"
 */
