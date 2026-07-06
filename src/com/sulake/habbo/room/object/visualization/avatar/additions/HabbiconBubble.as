package com.sulake.habbo.room.object.visualization.avatar.additions
{
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.room.object.visualization.avatar.AvatarVisualization;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import flash.display.BitmapData;
   import flash.filters.BlurFilter;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class HabbiconBubble implements _SafeCls_2485
   {
      
      private static const DEFAULT_VISIBLE_DURATION_MS:int = 3000;
      
      private static const INTRO_DURATION_MS:int = 180;
      
      private static const INTRO_START_OFFSET_Y:int = 12;
      
      private static const FADE_IN_DURATION_MS:int = 150;
      
      private static const FADE_OUT_DURATION_MS:int = 350;
      
      private static const BACKGROUND_VISIBLE_DURATION_MS:int = 3350;
      
      private static const BACKGROUND_FADE_OUT_DURATION_MS:int = 530;
      
      private static const ROOM_LARGE_OFFSET_X:int = -20;
      
      private static const ROOM_LARGE_OFFSET_Y:int = -126;
      
      private static const ROOM_SMALL_OFFSET_X:int = -10;
      
      private static const ROOM_SMALL_OFFSET_Y:int = -65;
      
      private static const DEFAULT_RELATIVE_DEPTH:Number = -0.2;
      
      private static const _SafeStr_10643:int = 2;
      
      private static const _SafeStr_10625:uint = 4294967295;
      
      private static const BACKGROUND_SHADOW_PADDING:int = 5;
      
      private static const BACKGROUND_CONTENT_INSET:int = 7;
      
      private static const BACKGROUND_SHADOW_OFFSET_X:Number = 1.5;
      
      private static const BACKGROUND_SHADOW_OFFSET_Y:Number = 2;
      
      private static const BACKGROUND_SHADOW_BLUR:int = 6;
      
      private static const BACKGROUND_SHADOW_ALPHA:Number = 0.55;
      
      private static const BACKGROUND_SHADOW_QUALITY:int = 2;
      
      private static const BACKGROUND_SHADOW_COLOR:uint = 0;
      
      private static const _SafeStr_8676:Object = {};
      
      private static const _SafeStr_8554:Object = {};
      
      private static const BACKGROUND_SHADOW_BITMAP_CACHE:Object = {};
      
      private var _SafeStr_4872:int = -1;
      
      private var _SafeStr_4736:AvatarVisualization;
      
      private var _SafeStr_6120:int;
      
      private var _SafeStr_4751:Number;
      
      private var _SafeStr_10284:int = 0;
      
      private var _SafeStr_10244:Boolean = false;
      
      private var _SafeStr_10200:int = 0;
      
      private var _bitmap:BitmapData;
      
      private var _SafeStr_5743:Boolean = false;
      
      private var _SafeStr_6037:Boolean = false;
      
      private var _SafeStr_6851:int = 0;
      
      private var _SafeStr_6660:Boolean = false;
      
      private var _SafeStr_6914:Boolean = false;
      
      private var _SafeStr_6826:int = 0;
      
      private var _SafeStr_4609:Object;
      
      private var _SafeStr_5698:int = 0;
      
      private var _SafeStr_8530:int = 0;
      
      private var _SafeStr_8105:int = 0;
      
      private var _SafeStr_7128:int = 0;
      
      private var _SafeStr_7065:int = 0;
      
      private var _SafeStr_6737:int = 0;
      
      private var _SafeStr_5385:int = -1;
      
      private var _lastComposedSourceAlpha:int = -1;
      
      private var _lastComposedBackgroundAlpha:int = -1;
      
      private var _SafeStr_8302:Boolean = false;
      
      private var _SafeStr_5267:Boolean = false;
      
      private var _SafeStr_8840:int = 0;
      
      private var _SafeStr_5611:Boolean = false;
      
      private var _relativeDepth:Number = -0.2;
      
      private var _SafeStr_8267:Boolean = false;
      
      private var _SafeStr_8000:Boolean = false;
      
      public function HabbiconBubble(param1:int, param2:int, param3:int, param4:AvatarVisualization)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_6120 = param2;
         _SafeStr_8840 = param3;
         _SafeStr_4736 = param4;
      }
      
      private static function getOutlineBitmap(param1:BitmapData, param2:String) : BitmapData
      {
         var _loc3_:BitmapData = _SafeStr_8676[param2] as BitmapData;
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = createOutlineBitmap(param1);
         _SafeStr_8676[param2] = _loc3_;
         return _loc3_;
      }
      
      private static function getMirroredBitmap(param1:BitmapData, param2:String) : BitmapData
      {
         var _loc3_:BitmapData = _SafeStr_8554[param2] as BitmapData;
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = createMirroredBitmap(param1);
         _SafeStr_8554[param2] = _loc3_;
         return _loc3_;
      }
      
      private static function createMirroredBitmap(param1:BitmapData) : BitmapData
      {
         var _loc2_:BitmapData = new BitmapData(param1.width,param1.height,true,0);
         var _loc3_:Matrix = new Matrix();
         _loc3_.scale(-1,1);
         _loc3_.translate(param1.width,0);
         _loc2_.draw(param1,_loc3_,null,null,null,false);
         return _loc2_;
      }
      
      private static function createOutlineBitmap(param1:BitmapData) : BitmapData
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:BitmapData = new BitmapData(param1.width + 2 * 2,param1.height + 2 * 2,true,0);
         var _loc3_:BitmapData = new BitmapData(param1.width,param1.height,true,4294967295);
         var _loc6_:Point = new Point();
         _loc3_.copyChannel(param1,param1.rect,_loc6_,8,8);
         _loc5_ = -2;
         while(_loc5_ <= 2)
         {
            _loc4_ = -2;
            while(_loc4_ <= 2)
            {
               if(!(_loc4_ == 0 && _loc5_ == 0))
               {
                  _loc6_.x = 2 + _loc4_;
                  _loc6_.y = 2 + _loc5_;
                  _loc2_.copyPixels(_loc3_,_loc3_.rect,_loc6_,null,null,true);
               }
               _loc4_++;
            }
            _loc5_++;
         }
         _loc3_.dispose();
         return _loc2_;
      }
      
      private static function getBackgroundShadowBitmap(param1:BitmapData, param2:String) : BitmapData
      {
         var _loc3_:BitmapData = BACKGROUND_SHADOW_BITMAP_CACHE[param2] as BitmapData;
         if(_loc3_ != null)
         {
            return _loc3_;
         }
         _loc3_ = createBackgroundShadowBitmap(param1);
         BACKGROUND_SHADOW_BITMAP_CACHE[param2] = _loc3_;
         return _loc3_;
      }
      
      private static function createBackgroundShadowBitmap(param1:BitmapData) : BitmapData
      {
         var _loc2_:BitmapData = new BitmapData(param1.width + 5 * 2,param1.height + 5 * 2,true,0);
         var _loc4_:BitmapData = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         var _loc6_:BitmapData = new BitmapData(param1.width,param1.height,true,0xFF000000 | 0);
         var _loc5_:BlurFilter = new BlurFilter(6,6,2);
         var _loc3_:Point = new Point(5 + 1.5,5 + 2);
         _loc6_.copyChannel(param1,param1.rect,new Point(),8,8);
         _loc4_.copyPixels(_loc6_,_loc6_.rect,_loc3_,null,null,true);
         _loc4_.colorTransform(_loc4_.rect,new ColorTransform(1,1,1,0.55));
         _loc2_.applyFilter(_loc4_,_loc4_.rect,new Point(),_loc5_);
         _loc6_.dispose();
         _loc4_.dispose();
         return _loc2_;
      }
      
      private static function drawBitmapLayer(param1:BitmapData, param2:BitmapData, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Matrix = null;
         if(param5 <= 0)
         {
            return;
         }
         if(param5 >= 255)
         {
            param1.copyPixels(param2,param2.rect,new Point(param3,param4),null,null,true);
            return;
         }
         _loc6_ = new Matrix();
         _loc6_.translate(param3,param4);
         param1.draw(param2,_loc6_,new ColorTransform(1,1,1,param5 / 255));
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get habbiconId() : int
      {
         return _SafeStr_6120;
      }
      
      public function get triggerSequence() : int
      {
         return _SafeStr_8840;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4736 == null;
      }
      
      public function set relativeDepth(param1:Number) : void
      {
         _relativeDepth = param1;
      }
      
      public function dispose() : void
      {
         if(_bitmap != null && !_SafeStr_5743)
         {
            _bitmap.dispose();
         }
         _bitmap = null;
         _SafeStr_5743 = false;
         _SafeStr_6037 = false;
         _SafeStr_6851 = 0;
         _SafeStr_6660 = false;
         _SafeStr_6914 = false;
         _SafeStr_6826 = 0;
         _SafeStr_7128 = 0;
         _SafeStr_7065 = 0;
         _SafeStr_6737 = 0;
         _lastComposedSourceAlpha = -1;
         _lastComposedBackgroundAlpha = -1;
         _SafeStr_5267 = false;
         _SafeStr_5611 = false;
         _SafeStr_8267 = false;
         _SafeStr_8000 = false;
         _SafeStr_4736 = null;
      }
      
      public function update(param1:IRoomObjectSprite, param2:Number) : void
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 64;
         var _loc6_:Boolean = !_SafeStr_5267;
         if(!param1)
         {
            return;
         }
         if(_SafeStr_5611 || _SafeStr_8105 > 0 && getTimer() >= _SafeStr_8105)
         {
            _SafeStr_5611 = true;
            param1.alpha = 0;
            param1.visible = false;
            return;
         }
         _SafeStr_4751 = param2;
         if(_loc6_)
         {
            _SafeStr_4609 = HabbiconAssetManager.getRuntimeAsset(_SafeStr_6120);
            _SafeStr_8302 = _SafeStr_4609 != null && Boolean(_SafeStr_4609.animated);
            _SafeStr_5698 = getTimer();
            _SafeStr_5385 = resolveFrameIndex(0);
            configureTiming();
            applyFrame(resolveBitmap(param2,resolveAlpha(_SafeStr_5698),resolveBackgroundAlpha(_SafeStr_5698)));
            _SafeStr_5267 = true;
         }
         _loc4_ = getTimer() - _SafeStr_5698;
         if(param2 < 48)
         {
            _loc3_ = -10;
            _loc5_ = -65;
            _loc7_ = 32;
         }
         else
         {
            _loc3_ = -20;
            _loc5_ = -126;
         }
         if(_SafeStr_4736.posture == "sit")
         {
            _loc5_ += _loc7_ / 2;
         }
         else if(_SafeStr_4736.posture == "lay")
         {
            _loc5_ += _loc7_;
         }
         _loc8_ = getIntroOffsetY(_loc4_);
         param1.asset = _bitmap;
         param1.offsetX = _loc3_ + resolveFrameAnchorCompensationX();
         param1.offsetY = _loc5_ + _loc8_ + resolveFrameAnchorCompensationY();
         param1.relativeDepth = _relativeDepth;
         if(_loc6_)
         {
            param1.visible = true;
            param1.alpha = 255;
            _SafeStr_10284 = 0;
            _SafeStr_10244 = false;
            _SafeStr_10200 = 0;
         }
      }
      
      public function animate(param1:IRoomObjectSprite) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:Boolean = false;
         var _loc4_:Boolean = false;
         if(!param1)
         {
            return false;
         }
         _loc8_ = getTimer();
         _loc2_ = _loc8_ - _SafeStr_5698;
         _SafeStr_4609 = HabbiconAssetManager.getRuntimeAsset(_SafeStr_6120);
         if(_SafeStr_4609 != null && Boolean(_SafeStr_4609.animated) != _SafeStr_8302)
         {
            _SafeStr_8302 = Boolean(_SafeStr_4609.animated);
            configureTiming();
         }
         _loc5_ = resolveFrameIndex(_loc2_);
         if(_SafeStr_4609 != null && _loc5_ != _SafeStr_5385)
         {
            _SafeStr_5385 = _loc5_;
            _loc4_ = true;
         }
         _loc10_ = resolveAlpha(_loc8_);
         _loc11_ = resolveBackgroundAlpha(_loc8_);
         if(_loc10_ != _lastComposedSourceAlpha || _loc11_ != _lastComposedBackgroundAlpha)
         {
            _loc4_ = true;
         }
         if(_loc4_)
         {
            applyFrame(resolveBitmap(_SafeStr_4751,_loc10_,_loc11_));
            _loc12_ = true;
         }
         if(_bitmap != null)
         {
            param1.asset = _bitmap;
         }
         param1.relativeDepth = _relativeDepth;
         _loc7_ = _SafeStr_4751 < 48 ? -65 : -126;
         if(_SafeStr_4736.posture == "sit")
         {
            _loc7_ += 64 / 2;
         }
         else if(_SafeStr_4736.posture == "lay")
         {
            _loc7_ += 64;
         }
         _loc9_ = getIntroOffsetY(_loc2_);
         param1.offsetY = _loc7_ + _loc9_ + resolveFrameAnchorCompensationY();
         param1.offsetX = (_SafeStr_4751 < 48 ? -10 : -20) + resolveFrameAnchorCompensationX();
         if(_loc8_ >= _SafeStr_8105)
         {
            _SafeStr_5611 = true;
            param1.alpha = 0;
            param1.visible = false;
            return true;
         }
         _loc3_ = Math.max(_loc10_,_loc11_);
         if(param1.alpha != 255)
         {
            param1.alpha = 255;
            _loc12_ = true;
         }
         param1.visible = _loc3_ > 0;
         return true;
      }
      
      private function resolveBitmap(param1:Number, param2:int = -1, param3:int = -1) : BitmapData
      {
         var _loc5_:BitmapData = null;
         var _loc8_:Array = null;
         var _loc9_:String = null;
         var _loc7_:BitmapData = null;
         var _loc6_:int = param1 < 48 ? 20 : 40;
         var _loc4_:Boolean = param1 < 48;
         if(param2 < 0)
         {
            param2 = resolveAlpha(getTimer());
         }
         if(param3 < 0)
         {
            param3 = resolveBackgroundAlpha(getTimer());
         }
         _SafeStr_6660 = false;
         _SafeStr_6914 = false;
         _SafeStr_6826 = _loc6_;
         if(_SafeStr_4609 != null && _SafeStr_4609.frames is Array && _SafeStr_4609.frames.length > 0)
         {
            _loc8_ = _SafeStr_4609.frames as Array;
            if(_SafeStr_5385 < 0 || _SafeStr_5385 >= _loc8_.length)
            {
               _SafeStr_5385 = 0;
            }
            _loc5_ = _loc4_ ? _loc8_[_SafeStr_5385].smallBitmap as BitmapData : _loc8_[_SafeStr_5385].bitmap as BitmapData;
         }
         else
         {
            _loc5_ = HabbiconAssetManager.getPreviewBitmap(_SafeStr_6120,_loc4_);
         }
         if(_loc5_ != null)
         {
            _SafeStr_6660 = false;
            _SafeStr_6914 = true;
            _SafeStr_6826 = _loc5_.width + 2 * 2 + 5 * 2;
            _lastComposedSourceAlpha = param2;
            _lastComposedBackgroundAlpha = param3;
            _loc9_ = createOutlineBitmapCacheKey(_loc4_);
            if(shouldMirrorHabbicon())
            {
               _loc9_ += ":mirrored";
               _loc5_ = getMirroredBitmap(_loc5_,_loc9_);
            }
            _loc7_ = getOutlineBitmap(_loc5_,_loc9_);
            return composeBitmap(_loc5_,_loc7_,getBackgroundShadowBitmap(_loc7_,_loc9_),_bitmap,param2,param3);
         }
         if(_bitmap != null && !_SafeStr_5743 && _SafeStr_6851 == _loc6_)
         {
            return _bitmap;
         }
         return createBitmap(_loc6_,seededColor(_SafeStr_6120 * 37));
      }
      
      private function applyFrame(param1:BitmapData) : void
      {
         setBitmap(param1,_SafeStr_6660,_SafeStr_6826,_SafeStr_6914);
      }
      
      private function setBitmap(param1:BitmapData, param2:Boolean, param3:int, param4:Boolean) : void
      {
         if(_bitmap === param1)
         {
            _SafeStr_5743 = param2;
            _SafeStr_6851 = param3;
            _SafeStr_6037 = param4;
            return;
         }
         if(_bitmap != null && !_SafeStr_5743)
         {
            _bitmap.dispose();
         }
         _bitmap = param1;
         _SafeStr_5743 = param2;
         _SafeStr_6851 = param3;
         _SafeStr_6037 = param4;
      }
      
      private function configureTiming() : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = Math.max(3000,150 + 350);
         var _loc1_:int = Math.max(3350,150 + 530);
         var _loc6_:int = int(_SafeStr_4609 != null ? int(_SafeStr_4609.playbackDurationMs) : 0);
         var _loc5_:Boolean = _SafeStr_4609 != null && Boolean(_SafeStr_4609.animated) && _SafeStr_4609.frames is Array && _SafeStr_4609.frames.length > 1 && _SafeStr_4609.steps is Array && _SafeStr_4609.steps.length > 0;
         _loc3_ = _SafeStr_5698 + _loc2_;
         _loc4_ = _loc3_ - 350;
         _SafeStr_7128 = _loc3_;
         _SafeStr_6737 = _SafeStr_5698 + _loc1_;
         _SafeStr_7065 = _SafeStr_6737 - 530;
         _SafeStr_8105 = Math.max(_loc3_,_SafeStr_6737);
         _SafeStr_8530 = _loc4_;
      }
      
      private function resolveFrameIndex(param1:int) : int
      {
         var _loc2_:Object = getCurrentStep(param1);
         if(_SafeStr_4609 == null || _SafeStr_4609.frames == null || _SafeStr_4609.frames.length == 0)
         {
            return 0;
         }
         if(_loc2_ == null)
         {
            return 0;
         }
         return Math.max(0,Math.min(int(_loc2_.sourceFrame),_SafeStr_4609.frames.length - 1));
      }
      
      private function getCurrentStep(param1:int) : Object
      {
         var _loc6_:Array = null;
         var _loc3_:int = 0;
         var _loc5_:Object = null;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(_SafeStr_4609 == null || !(_SafeStr_4609.steps is Array) || _SafeStr_4609.steps.length == 0)
         {
            return null;
         }
         _loc6_ = _SafeStr_4609.steps as Array;
         if(_loc6_.length == 1)
         {
            return _loc6_[0];
         }
         for each(_loc5_ in _loc6_)
         {
            _loc2_ += Math.max(1,int(_loc5_.durationMs));
         }
         if(_loc2_ <= 0)
         {
            return _loc6_[0];
         }
         _loc3_ = param1;
         if(_SafeStr_4609.animated)
         {
            _loc3_ %= _loc2_;
         }
         else if(_loc3_ >= _loc2_)
         {
            return _loc6_[_loc6_.length - 1];
         }
         _loc2_ = 0;
         _loc4_ = 0;
         while(_loc4_ < _loc6_.length)
         {
            _loc5_ = _loc6_[_loc4_];
            _loc2_ += Math.max(1,int(_loc5_.durationMs));
            if(_loc3_ < _loc2_)
            {
               return _loc5_;
            }
            _loc4_++;
         }
         return _loc6_[_loc6_.length - 1];
      }
      
      private function getIntroOffsetY(param1:int) : int
      {
         var _loc2_:Number = Math.min(1,Math.max(0,param1 / 180));
         return int(Math.round((1 - _loc2_) * 12));
      }
      
      private function resolveAlpha(param1:int) : int
      {
         var _loc3_:Number = Math.min(1,Math.max(0,(param1 - _SafeStr_5698) / 150));
         var _loc2_:Number = param1 < _SafeStr_8530 ? 1 : 1 - Math.min(1,Math.max(0,(param1 - _SafeStr_8530) / 350));
         if(_SafeStr_7128 > 0 && param1 >= _SafeStr_7128)
         {
            return 0;
         }
         return int(Math.round(255 * Math.min(_loc3_,_loc2_)));
      }
      
      private function resolveBackgroundAlpha(param1:int) : int
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = Math.min(1,Math.max(0,(param1 - _SafeStr_5698) / 150));
         _loc2_ = param1 < _SafeStr_7065 ? 1 : 1 - Math.min(1,Math.max(0,(param1 - _SafeStr_7065) / 530));
         return int(Math.round(255 * Math.min(_loc3_,_loc2_)));
      }
      
      private function resolveFrameAnchorCompensationX() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(_bitmap == null)
         {
            return 0;
         }
         if(_SafeStr_4609 == null)
         {
            return _SafeStr_6037 ? -7 : 0;
         }
         _loc1_ = resolveBaseDimension("baseWidth");
         _loc2_ = _bitmap.width;
         return int(Math.round((_loc1_ - _loc2_) * 0.5));
      }
      
      private function resolveFrameAnchorCompensationY() : int
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(_bitmap == null)
         {
            return 0;
         }
         if(_SafeStr_4609 == null)
         {
            return _SafeStr_6037 ? -7 : 0;
         }
         _loc2_ = resolveBaseDimension("baseHeight");
         _loc1_ = _bitmap.height;
         return _loc2_ - _loc1_ + (_SafeStr_6037 ? 7 : 0);
      }
      
      private function resolveBaseDimension(param1:String) : int
      {
         var _loc2_:int = int(_SafeStr_4609[param1]);
         if(_SafeStr_4751 < 48)
         {
            return Math.max(1,int(Math.round(_loc2_ * 0.5)));
         }
         return Math.max(1,_loc2_);
      }
      
      private function createBitmap(param1:int, param2:uint) : BitmapData
      {
         var _loc3_:BitmapData = new BitmapData(param1,param1,true,0);
         var _loc4_:int = Math.max(2,param1 / 8);
         var _loc5_:int = Math.max(1,param1 / 4);
         _loc3_.fillRect(_loc3_.rect,0);
         _loc3_.fillRect(new Rectangle(_loc4_,_loc4_,param1 - _loc4_ * 2,param1 - _loc4_ * 2),0xFF000000 | param2);
         _loc3_.fillRect(new Rectangle(_loc5_,_loc5_,param1 - _loc5_ * 2,param1 - _loc5_ * 2),4294967295);
         return _loc3_;
      }
      
      private function createOutlineBitmapCacheKey(param1:Boolean) : String
      {
         var _loc2_:Boolean = _SafeStr_4609 != null && _SafeStr_4609.frames is Array && _SafeStr_4609.frames.length > 0;
         var _loc3_:String = _loc2_ ? (_SafeStr_4609.animated ? "animated" : "runtime") : "preview";
         return _SafeStr_6120 + ":" + _loc3_ + ":" + (param1 ? "small" : "large") + ":" + _SafeStr_5385;
      }
      
      private function shouldMirrorHabbicon() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(!_SafeStr_8267)
         {
            _loc2_ = int(_SafeStr_4736 != null ? _SafeStr_4736.habbiconFacingDirection : 0);
            _loc1_ = HabbiconAssetManager.getDirection(_SafeStr_6120);
            _SafeStr_8000 = _loc2_ != 0 && _loc1_ != 0 && _loc2_ != _loc1_;
            _SafeStr_8267 = true;
         }
         return _SafeStr_8000;
      }
      
      private function composeBitmap(param1:BitmapData, param2:BitmapData, param3:BitmapData, param4:BitmapData, param5:int, param6:int) : BitmapData
      {
         var _loc7_:BitmapData = null;
         if(param4 != null && !_SafeStr_5743 && param4.width == param3.width && param4.height == param3.height)
         {
            _loc7_ = param4;
            _loc7_.fillRect(_loc7_.rect,0);
         }
         else
         {
            _loc7_ = new BitmapData(param3.width,param3.height,true,0);
         }
         drawBitmapLayer(_loc7_,param3,0,0,param6);
         drawBitmapLayer(_loc7_,param2,5,5,param6);
         drawBitmapLayer(_loc7_,param1,7,7,param5);
         return _loc7_;
      }
      
      private function seededColor(param1:int) : uint
      {
         switch(param1 % 6)
         {
            case 0:
               return 16371247;
            case 1:
               return 15964719;
            case 2:
               return 15695663;
            case 3:
               return 9358143;
            case 4:
               return 5095656;
            default:
               return 12813557;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2485 = "_-GZ"
 * @identifier _SafeStr_4609 = "_-w11"
 * @identifier _SafeStr_4736 = "_-v7"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5385 = "_-Q2Y"
 * @identifier _SafeStr_5611 = "_-Mt"
 * @identifier _SafeStr_5698 = "_-Z1S"
 * @identifier _SafeStr_5743 = "_-S2g"
 * @identifier _SafeStr_6037 = "_-91Z"
 * @identifier _SafeStr_6120 = "_-75"
 * @identifier _SafeStr_6660 = "_-9l"
 * @identifier _SafeStr_6737 = "_-V1n"
 * @identifier _SafeStr_6826 = "_-92i"
 * @identifier _SafeStr_6851 = "_-31V"
 * @identifier _SafeStr_6914 = "_-J24"
 * @identifier _SafeStr_7065 = "_-L2P"
 * @identifier _SafeStr_7128 = "_-p1k"
 * @identifier _SafeStr_8000 = "_-ky"
 * @identifier _SafeStr_8105 = "_-v"
 * @identifier _SafeStr_8267 = "_-22r"
 * @identifier _SafeStr_8302 = "_-n1D"
 * @identifier _SafeStr_8530 = "_-K2z"
 * @identifier _SafeStr_8554 = "_-c19"
 * @identifier _SafeStr_8676 = "_-2X"
 * @identifier _SafeStr_8840 = "_-42x"
 * @identifier _SafeStr_10200 = "_-P1P"
 * @identifier _SafeStr_10244 = "_-IQ"
 * @identifier _SafeStr_10284 = "_-Ay"
 * @identifier _SafeStr_10625 = "_-N1Q"
 * @identifier _SafeStr_10643 = "_-Mc"
 */
