package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   
   public class NumberBubble implements _SafeCls_2485
   {
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_4736:AvatarVisualization;
      
      private var _SafeStr_5171:BitmapDataAsset;
      
      private var _SafeStr_4751:Number;
      
      private var _SafeStr_7964:int = 0;
      
      private var _SafeStr_5618:int = 0;
      
      private var _SafeStr_8058:Boolean = false;
      
      private var _SafeStr_6518:int = 0;
      
      public function NumberBubble(param1:int, param2:int, param3:AvatarVisualization)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_7964 = param2;
         _SafeStr_4736 = param3;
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
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(!param1)
         {
            return;
         }
         _SafeStr_4751 = param2;
         if(_SafeStr_7964 > 0)
         {
            _loc5_ = 64;
            if(param2 < 48)
            {
               _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset("number_" + _SafeStr_7964 + "_small_png") as BitmapDataAsset;
               _loc3_ = -6;
               _loc4_ = -52;
               _loc5_ = 32;
            }
            else
            {
               _SafeStr_5171 = _SafeStr_4736.getAvatarRendererAsset("number_" + _SafeStr_7964 + "_png") as BitmapDataAsset;
               _loc3_ = -8;
               _loc4_ = -105;
            }
            if(_SafeStr_4736.posture == "sit")
            {
               _loc4_ += _loc5_ / 2;
            }
            else if(_SafeStr_4736.posture == "lay")
            {
               _loc4_ += _loc5_;
            }
            if(_SafeStr_5171 != null)
            {
               param1.visible = true;
               param1.asset = _SafeStr_5171.content as BitmapData;
               param1.offsetX = _loc3_;
               param1.offsetY = _loc4_;
               param1.relativeDepth = -0.01;
               _SafeStr_5618 = 1;
               _SafeStr_8058 = true;
               _SafeStr_6518 = 0;
               param1.alpha = 0;
            }
            else
            {
               param1.visible = false;
            }
         }
         else if(param1.visible)
         {
            _SafeStr_5618 = -1;
         }
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         var _loc2_:int = 0;
         if(!param1)
         {
            return false;
         }
         if(_SafeStr_5171)
         {
            param1.asset = _SafeStr_5171.content as BitmapData;
         }
         var _loc3_:int = param1.alpha;
         var _loc4_:Boolean = false;
         if(_SafeStr_8058)
         {
            _SafeStr_6518 = _SafeStr_6518 + 1;
            if(_SafeStr_6518 < 10)
            {
               return false;
            }
            if(_SafeStr_5618 < 0)
            {
               if(_SafeStr_4751 < 48)
               {
                  param1.offsetY -= 2;
               }
               else
               {
                  param1.offsetY -= 4;
               }
            }
            else
            {
               _loc2_ = 4;
               if(_SafeStr_4751 < 48)
               {
                  _loc2_ = 8;
               }
               if(_SafeStr_6518 % _loc2_ == 0)
               {
                  param1.offsetY -= 1;
                  _loc4_ = true;
               }
            }
         }
         if(_SafeStr_5618 > 0)
         {
            if(_loc3_ < 255)
            {
               _loc3_ += 32;
            }
            if(_loc3_ >= 255)
            {
               _loc3_ = 255;
               _SafeStr_5618 = 0;
            }
            param1.alpha = _loc3_;
            return true;
         }
         if(_SafeStr_5618 < 0)
         {
            if(_loc3_ >= 0)
            {
               _loc3_ -= 32;
            }
            if(_loc3_ <= 0)
            {
               _SafeStr_5618 = 0;
               _SafeStr_8058 = false;
               _loc3_ = 0;
               param1.visible = false;
            }
            param1.alpha = _loc3_;
            return true;
         }
         return _loc4_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2485 = "_-GZ"
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5171 = "_-aU"
 * @identifier _SafeStr_5618 = "_-Rj"
 * @identifier _SafeStr_6518 = "_-UY"
 * @identifier _SafeStr_7964 = "_-C1J"
 * @identifier _SafeStr_8058 = "_-pb"
 */
