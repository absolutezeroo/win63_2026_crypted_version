package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   public class FloatingHeart extends ExpressionAddition
   {
      
      private static const DELAY_BEFORE_ANIMATION:int = 300;
      
      private static const STATE_DELAY:int = 0;
      
      private static const STATE_FADE_IN:int = 1;
      
      private static const STATE_FLOAT:int = 2;
      
      private static const STATE_COMPLETE:int = 3;
      
      private var _SafeStr_5171:BitmapDataAsset;
      
      private var _startTime:int;
      
      private var _SafeStr_4963:Number = 0;
      
      private var _offsetY:int;
      
      private var _SafeStr_4751:Number;
      
      private var _SafeStr_4597:int = -1;
      
      public function FloatingHeart(param1:int, param2:int, param3:AvatarVisualization)
      {
         super(param1,param2,param3);
         _startTime = getTimer();
         _SafeStr_4597 = 0;
      }
      
      override public function animate(param1:IRoomObjectSprite) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc2_:int = 0;
         if(!param1)
         {
            return false;
         }
         if(_SafeStr_5171)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
         }
         if(_SafeStr_4597 == 0)
         {
            if(getTimer() - _startTime < 300)
            {
               return false;
            }
            _SafeStr_4597 = 1;
            param1.alpha = 0;
            param1.visible = true;
            _SafeStr_4963 = 0;
            return true;
         }
         if(_SafeStr_4597 == 1)
         {
            _SafeStr_4963 += 0.1;
            param1.offsetY = _offsetY;
            param1.alpha = Math.pow(_SafeStr_4963,0.9) * 255;
            if(_SafeStr_4963 >= 1)
            {
               _SafeStr_4963 = 0;
               param1.alpha = 255;
               _SafeStr_4597 = 2;
            }
            return true;
         }
         if(_SafeStr_4597 == 2)
         {
            _loc3_ = Math.pow(_SafeStr_4963,0.9);
            _SafeStr_4963 += 0.05;
            _loc2_ = _SafeStr_4751 < 48 ? -30 : -40;
            param1.offsetY = _offsetY + (_SafeStr_4963 < 1 ? _loc3_ : 1) * _loc2_;
            param1.alpha = (1 - _loc3_) * 255;
            if(param1.alpha <= 0)
            {
               param1.visible = false;
               _SafeStr_4597 = 3;
            }
            return true;
         }
         return false;
      }
      
      override public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Number = NaN;
         if(!param1)
         {
            return;
         }
         _SafeStr_4751 = param2;
         var _loc4_:int = 64;
         if(param2 < 48)
         {
            _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset("user_blowkiss_small_png") as BitmapDataAsset;
            if(_SafeStr_4736.angle == 90 || _SafeStr_4736.angle == 270)
            {
               _loc3_ = 0;
            }
            else if(_SafeStr_4736.angle == 135 || _SafeStr_4736.angle == 180 || _SafeStr_4736.angle == 225)
            {
               _loc3_ = 6;
            }
            else
            {
               _loc3_ = -6;
            }
            _offsetY = -38;
            _loc4_ = 32;
         }
         else
         {
            _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset("user_blowkiss_png") as BitmapDataAsset;
            if(_SafeStr_4736.angle == 90 || _SafeStr_4736.angle == 270)
            {
               _loc3_ = -3;
            }
            else if(_SafeStr_4736.angle == 135 || _SafeStr_4736.angle == 180 || _SafeStr_4736.angle == 225)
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
            _offsetY += _loc4_;
         }
         if(_SafeStr_5171 != null)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
            param1.offsetX = _loc3_;
            param1.offsetY = _offsetY;
            param1.relativeDepth = -0.02;
            param1.alpha = 0;
            _loc5_ = _SafeStr_4963;
            animate(param1);
            _SafeStr_4963 = _loc5_;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4963 = "_-l1d"
 * @identifier _SafeStr_5171 = "_-aU"
 */
