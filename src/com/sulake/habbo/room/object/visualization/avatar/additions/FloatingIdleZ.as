package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   public class FloatingIdleZ implements _SafeCls_2485
   {
      
      private static const DELAY_BEFORE_ANIMATION:int = 2000;
      
      private static const DELAY_PER_FRAME:int = 2000;
      
      private static const STATE_DELAY:int = 0;
      
      private static const STATE_FRAME_A:int = 1;
      
      private static const STATE_FRAME_B:int = 2;
      
      protected var _SafeStr_4872:int;
      
      protected var _SafeStr_4736:AvatarVisualization;
      
      private var _SafeStr_5171:BitmapDataAsset;
      
      private var _startTime:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_4751:Number;
      
      private var _SafeStr_4597:int = -1;
      
      public function FloatingIdleZ(param1:int, param2:AvatarVisualization)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4736 = param2;
         _startTime = getTimer();
         _SafeStr_4597 = 0;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4736 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_4736 = null;
         _SafeStr_5171 = null;
      }
      
      protected function getAssetNameForFrame(param1:int) : String
      {
         var _loc2_:String = "left";
         if(_SafeStr_4736.angle == 135 || _SafeStr_4736.angle == 180 || _SafeStr_4736.angle == 225 || _SafeStr_4736.angle == 270)
         {
            _loc2_ = "right";
         }
         return "user_idle_" + _loc2_ + "_" + param1 + (_SafeStr_4751 < 48 ? "_small" : "") + "_png";
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         if(_SafeStr_4597 == 0)
         {
            if(getTimer() - _startTime >= 2000)
            {
               _SafeStr_4597 = 1;
               _startTime = getTimer();
               _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset(getAssetNameForFrame(1)) as BitmapDataAsset;
            }
         }
         if(_SafeStr_4597 == 1)
         {
            if(getTimer() - _startTime >= 2000)
            {
               _SafeStr_4597 = 2;
               _startTime = getTimer();
               _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset(getAssetNameForFrame(2)) as BitmapDataAsset;
            }
         }
         if(_SafeStr_4597 == 2)
         {
            if(getTimer() - _startTime >= 2000)
            {
               _SafeStr_4597 = 1;
               _startTime = getTimer();
               _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset(getAssetNameForFrame(1)) as BitmapDataAsset;
            }
         }
         if(_SafeStr_5171)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
            param1.alpha = 255;
            param1.visible = true;
         }
         else
         {
            param1.visible = false;
         }
         return false;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         var _loc3_:int = 0;
         if(!param1)
         {
            return;
         }
         _SafeStr_4751 = param2;
         _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset(getAssetNameForFrame(_SafeStr_4597 == 1 ? 1 : 2)) as BitmapDataAsset;
         var _loc4_:int = 64;
         if(param2 < 48)
         {
            if(_SafeStr_4736.angle == 135 || _SafeStr_4736.angle == 180 || _SafeStr_4736.angle == 225 || _SafeStr_4736.angle == 270)
            {
               _loc3_ = 10;
            }
            else
            {
               _loc3_ = -16;
            }
            _offsetY = -38;
            _loc4_ = 32;
         }
         else
         {
            if(_SafeStr_4736.angle == 135 || _SafeStr_4736.angle == 180 || _SafeStr_4736.angle == 225 || _SafeStr_4736.angle == 270)
            {
               _loc3_ = 22;
            }
            else
            {
               _loc3_ = -30;
            }
            _offsetY = -70;
         }
         if(_SafeStr_4736.posture == "sit")
         {
            _offsetY += _loc4_ / 2;
         }
         else if(_SafeStr_4736.posture == "lay")
         {
            _offsetY += _loc4_ - 0.3 * _loc4_;
         }
         if(_SafeStr_5171 != null)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
            param1.offsetX = _loc3_;
            param1.offsetY = _offsetY;
            param1.relativeDepth = -0.02;
            param1.alpha = 0;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2485 = "_-GZ"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5171 = "_-aU"
 */
