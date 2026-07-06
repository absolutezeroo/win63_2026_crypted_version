package com.sulake.habbo.room.object.visualization.pet
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.data.AnimationData;
   import com.sulake.habbo.room.object.visualization.data.AnimationFrame;
   import com.sulake.habbo.room.object.visualization.data.AnimationStateData;
   import com.sulake.habbo.room.object.visualization.furniture.AnimatedFurnitureVisualization;
   import com.sulake.habbo.room.object.visualization.furniture.FurnitureVisualizationData;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   
   public class AnimatedPetVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const HEAD_SPRITE_TAG:String = "head";
      
      private static const SADDLE_SPRITE_TAG:String = "saddle";
      
      private static const HAIR_SPRITE_TAG:String = "hair";
      
      private static const ADDITIONAL_SPRITE_COUNT:int = 1;
      
      private static const EXPERIENCE_BUBBLE_VISIBLE_IN_MS:int = 1000;
      
      private static const EXPERIENCE_BUBBLE_ASSET_NAME:String = "pet_experience_bubble_png";
      
      private static const POSTURE_ANIMATION_INDEX:int = 0;
      
      private static const GESTURE_ANIMATION_INDEX:int = 1;
      
      private static const _SafeStr_10683:int = 2;
      
      private var _SafeStr_4924:String = "";
      
      private var _SafeStr_7582:String = "";
      
      private var _SafeStr_7789:Boolean = false;
      
      private var _headDirection:int = 0;
      
      private var _SafeStr_5294:ExperienceData;
      
      private var _SafeStr_7448:int = 0;
      
      private var _SafeStr_8949:int = 0;
      
      private var _SafeStr_4795:AnimatedPetVisualizationData = null;
      
      private var _paletteName:String = "";
      
      private var _SafeStr_8638:int = -1;
      
      private var _SafeStr_6676:Array = [];
      
      private var _SafeStr_7910:Array = [];
      
      private var _SafeStr_8040:Array = [];
      
      private var _color:int = 16777215;
      
      private var _headOnly:Boolean = false;
      
      private var _SafeStr_8830:Boolean = false;
      
      private var _animationStates:Array = [];
      
      private var _SafeStr_6791:Boolean = false;
      
      private var _headSprites:Array = [];
      
      private var _nonHeadSprites:Array = [];
      
      private var _saddleSprites:Array = [];
      
      private var _SafeStr_10160:int = -1;
      
      public function AnimatedPetVisualization()
      {
         super();
         while(_animationStates.length < 2)
         {
            _animationStates.push(new AnimationStateData());
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AnimationStateData = null;
         super.dispose();
         if(_animationStates != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _animationStates.length)
            {
               _loc1_ = _animationStates[_loc2_] as AnimationStateData;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _animationStates = null;
         }
         if(_SafeStr_5294)
         {
            _SafeStr_5294.dispose();
            _SafeStr_5294 = null;
         }
      }
      
      override protected function getAnimationId(param1:AnimationStateData) : int
      {
         return param1.animationId;
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         var _loc2_:BitmapDataAsset = null;
         if(!(param1 is AnimatedPetVisualizationData))
         {
            return false;
         }
         _SafeStr_4795 = param1 as AnimatedPetVisualizationData;
         var _loc3_:BitmapData = null;
         if(_SafeStr_4795.commonAssets != null)
         {
            _loc2_ = _SafeStr_4795.commonAssets.getAssetByName("pet_experience_bubble_png") as BitmapDataAsset;
            if(_loc2_ != null)
            {
               _loc3_ = (_loc2_.content as BitmapData).clone();
               _SafeStr_5294 = new ExperienceData(_loc3_);
            }
         }
         if(super.initialize(param1))
         {
            return true;
         }
         return false;
      }
      
      override protected function set direction(param1:int) : void
      {
         if(super.direction != param1)
         {
            super.direction = param1;
            _SafeStr_6418 = true;
         }
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         super.update(param1,param2,param3,param4);
         updateExperienceBubble(param2);
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         var _loc3_:int = 0;
         var _loc2_:IRoomObject = object;
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getDirection().x;
            if(_loc3_ != _SafeStr_10160)
            {
               _SafeStr_10160 = _loc3_;
               resetAllAnimationFrames();
            }
         }
         return super.updateAnimation(param1);
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc5_:String = null;
         var _loc10_:String = null;
         var _loc11_:Number = NaN;
         var _loc7_:int = 0;
         var _loc2_:Number = NaN;
         var _loc6_:int = 0;
         var _loc8_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc16_:int = 0;
         var _loc15_:Array = null;
         var _loc12_:Array = null;
         var _loc17_:Array = null;
         var _loc9_:int = 0;
         var _loc3_:Number = NaN;
         var _loc13_:IRoomObject = object;
         if(_loc13_ == null)
         {
            return false;
         }
         var _loc14_:IRoomObjectModel = _loc13_.getModel();
         if(_loc14_ == null)
         {
            return false;
         }
         if(_loc14_.getUpdateID() != _SafeStr_4811)
         {
            _loc5_ = _loc14_.getString("figure_posture");
            _loc10_ = _loc14_.getString("figure_gesture");
            _loc11_ = _loc14_.getNumber("figure_posture");
            if(!isNaN(_loc11_))
            {
               _loc7_ = _SafeStr_4795.getPostureCount(_SafeStr_4728);
               if(_loc7_ > 0)
               {
                  _loc5_ = _SafeStr_4795.getPostureForAnimation(_SafeStr_4728,_loc11_ % _loc7_,true);
                  _loc10_ = null;
               }
            }
            _loc2_ = _loc14_.getNumber("figure_gesture");
            if(!isNaN(_loc2_))
            {
               _loc6_ = _SafeStr_4795.getGestureCount(_SafeStr_4728);
               if(_loc6_ > 0)
               {
                  _loc10_ = _SafeStr_4795.getGestureForAnimation(_SafeStr_4728,_loc2_ % _loc6_);
               }
            }
            validateActions(_loc5_,_loc10_);
            _loc8_ = _loc14_.getNumber("furniture_alpha_multiplier");
            if(isNaN(_loc8_))
            {
               _loc8_ = 1;
            }
            if(_loc8_ != _SafeStr_6252)
            {
               _SafeStr_6252 = _loc8_;
               _SafeStr_5847 = true;
            }
            _SafeStr_7789 = _loc14_.getNumber("figure_sleep") > 0;
            _loc4_ = _loc14_.getNumber("head_direction");
            if(!isNaN(_loc4_) && _SafeStr_4795.isAllowedToTurnHead)
            {
               _headDirection = _loc4_;
            }
            else
            {
               _headDirection = _loc13_.getDirection().x;
            }
            _SafeStr_7448 = _loc14_.getNumber("figure_experience_timestamp");
            _SafeStr_8949 = _loc14_.getNumber("figure_gained_experience");
            _loc16_ = _loc14_.getNumber("pet_palette_index");
            if(_loc16_ != _SafeStr_8638)
            {
               _SafeStr_8638 = _loc16_;
               _paletteName = _SafeStr_8638.toString();
            }
            _loc15_ = _loc14_.getNumberArray("pet_custom_layer_ids");
            _SafeStr_6676 = _loc15_ != null ? _loc15_ : [];
            _loc12_ = _loc14_.getNumberArray("pet_custom_part_ids");
            _SafeStr_7910 = _loc12_ != null ? _loc12_ : [];
            _loc17_ = _loc14_.getNumberArray("pet_custom_palette_ids");
            _SafeStr_8040 = _loc17_ != null ? _loc17_ : [];
            _loc9_ = _loc14_.getNumber("pet_is_riding");
            _SafeStr_8830 = !isNaN(_loc9_) && _loc9_ > 0;
            _loc3_ = _loc14_.getNumber("pet_color");
            if(!isNaN(_loc3_) && _loc3_ != _color)
            {
               _color = _loc3_;
            }
            _headOnly = _loc14_.getNumber("pet_head_only") > 0;
            _SafeStr_4811 = _loc14_.getUpdateID();
            return true;
         }
         return false;
      }
      
      private function updateExperienceBubble(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:IRoomObjectSprite = null;
         if(_SafeStr_5294 != null)
         {
            _SafeStr_5294.alpha = 0;
            if(_SafeStr_7448 > 0)
            {
               _loc2_ = param1 - _SafeStr_7448;
               if(_loc2_ < 1000)
               {
                  _SafeStr_5294.alpha = Math.sin(_loc2_ / 1000 * 3.141592653589793) * 255;
                  _SafeStr_5294.setExperience(_SafeStr_8949);
               }
               else
               {
                  _SafeStr_7448 = 0;
               }
               _loc3_ = getSprite(spriteCount - 1);
               if(_loc3_ != null)
               {
                  if(_SafeStr_5294.alpha > 0)
                  {
                     _loc3_.asset = _SafeStr_5294.image;
                     _loc3_.offsetX = -20;
                     _loc3_.offsetY = -80;
                     _loc3_.alpha = _SafeStr_5294.alpha;
                     _loc3_.visible = true;
                  }
                  else
                  {
                     _loc3_.asset = null;
                     _loc3_.visible = false;
                  }
               }
            }
         }
      }
      
      private function validateActions(param1:String, param2:String) : void
      {
         var _loc3_:int = 0;
         if(param1 != _SafeStr_4924)
         {
            _SafeStr_4924 = param1;
            _loc3_ = _SafeStr_4795.getAnimationForPosture(_SafeStr_4728,param1);
            setAnimationForIndex(0,_loc3_);
         }
         if(_SafeStr_4795.getGestureDisabled(_SafeStr_4728,param1))
         {
            param2 = null;
         }
         if(param2 != _SafeStr_7582)
         {
            _SafeStr_7582 = param2;
            _loc3_ = _SafeStr_4795.getAnimationForGesture(_SafeStr_4728,param2);
            setAnimationForIndex(1,_loc3_);
         }
      }
      
      override protected function updateLayerCount(param1:int, param2:Number) : void
      {
         super.updateLayerCount(param1,param2);
         _headSprites = [];
      }
      
      override protected function getAdditionalSpriteCount(param1:Number) : int
      {
         return super.getAdditionalSpriteCount(param1) + 1;
      }
      
      override protected function setAnimation(param1:int) : void
      {
      }
      
      private function getAnimationStateData(param1:int) : AnimationStateData
      {
         var _loc2_:* = null;
         if(param1 >= 0 && param1 < _animationStates.length)
         {
            return _animationStates[param1];
         }
         return null;
      }
      
      private function setAnimationForIndex(param1:int, param2:int) : void
      {
         var _loc3_:AnimationStateData = getAnimationStateData(param1);
         if(_loc3_ != null)
         {
            if(setSubAnimation(_loc3_,param2))
            {
               _SafeStr_6791 = false;
            }
         }
      }
      
      override protected function resetAllAnimationFrames() : void
      {
         var _loc2_:int = 0;
         var _loc1_:AnimationStateData = null;
         _SafeStr_6791 = false;
         _loc2_ = _animationStates.length - 1;
         while(_loc2_ >= 0)
         {
            _loc1_ = _animationStates[_loc2_];
            if(_loc1_ != null)
            {
               _loc1_.setLayerCount(animatedLayerCount);
            }
            _loc2_--;
         }
      }
      
      override protected function updateAnimations(param1:Number) : int
      {
         var _loc5_:int = 0;
         var _loc4_:AnimationStateData = null;
         var _loc6_:int = 0;
         if(_SafeStr_6791)
         {
            return 0;
         }
         var _loc3_:Boolean = true;
         var _loc2_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < _animationStates.length)
         {
            _loc4_ = _animationStates[_loc5_];
            if(_loc4_ != null)
            {
               if(!_loc4_.animationOver)
               {
                  _loc6_ = updateFramesForAnimation(_loc4_,param1);
                  _loc2_ |= _loc6_;
                  if(!_loc4_.animationOver)
                  {
                     _loc3_ = false;
                  }
                  else if(AnimationData.isTransitionFromAnimation(_loc4_.animationId) || AnimationData.isTransitionToAnimation(_loc4_.animationId))
                  {
                     setAnimationForIndex(_loc5_,_loc4_.animationAfterTransitionId);
                     _loc3_ = false;
                  }
               }
            }
            _loc5_++;
         }
         _SafeStr_6791 = _loc3_;
         return _loc2_;
      }
      
      override protected function getFrameNumber(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:AnimationStateData = null;
         var _loc5_:AnimationFrame = null;
         _loc4_ = _animationStates.length - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _animationStates[_loc4_];
            if(_loc3_ != null)
            {
               _loc5_ = _loc3_.getFrame(param2);
               if(_loc5_ != null)
               {
                  return _loc5_.id;
               }
            }
            _loc4_--;
         }
         return super.getFrameNumber(param1,param2);
      }
      
      override protected function getPostureForAssetFile(param1:int, param2:String) : String
      {
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc4_:Array = param2.split("_");
         var _loc3_:int = int(_loc4_.length);
         _loc5_ = 0;
         while(_loc5_ < _loc4_.length)
         {
            if(_loc4_[_loc5_] == "64" || _loc4_[_loc5_] == "32")
            {
               _loc3_ = _loc5_ + 3;
               break;
            }
            _loc5_++;
         }
         var _loc7_:String = null;
         if(_loc3_ < _loc4_.length)
         {
            _loc6_ = _loc4_[_loc3_];
            _loc6_ = _loc6_.split("@")[0];
            _loc7_ = _SafeStr_4795.getPostureForAnimation(param1,int(_loc6_) / 100,false);
            if(_loc7_ == null)
            {
               _loc7_ = _SafeStr_4795.getGestureForAnimationId(param1,int(_loc6_) / 100);
            }
         }
         return _loc7_;
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc6_:int = 0;
         var _loc5_:AnimationStateData = null;
         var _loc7_:AnimationFrame = null;
         var _loc4_:int = super.getSpriteXOffset(param1,param2,param3);
         _loc6_ = _animationStates.length - 1;
         while(_loc6_ >= 0)
         {
            _loc5_ = _animationStates[_loc6_];
            if(_loc5_ != null)
            {
               _loc7_ = _loc5_.getFrame(param3);
               if(_loc7_ != null)
               {
                  _loc4_ += _loc7_.x;
               }
            }
            _loc6_--;
         }
         return _loc4_;
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc6_:int = 0;
         var _loc5_:AnimationStateData = null;
         var _loc7_:AnimationFrame = null;
         var _loc4_:int = super.getSpriteYOffset(param1,param2,param3);
         _loc6_ = _animationStates.length - 1;
         while(_loc6_ >= 0)
         {
            _loc5_ = _animationStates[_loc6_];
            if(_loc5_ != null)
            {
               _loc7_ = _loc5_.getFrame(param3);
               if(_loc7_ != null)
               {
                  _loc4_ += _loc7_.y;
               }
            }
            _loc6_--;
         }
         return _loc4_;
      }
      
      override protected function getAsset(param1:String, param2:int = -1) : _SafeCls_3904
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc4_:* = null;
         if(assetCollection != null)
         {
            _loc3_ = _SafeStr_6676.indexOf(param2);
            _loc5_ = _paletteName;
            _loc6_ = -1;
            _loc7_ = -1;
            if(_loc3_ > -1)
            {
               _loc6_ = int(_SafeStr_7910[_loc3_]);
               _loc7_ = int(_SafeStr_8040[_loc3_]);
               _loc5_ = _loc7_ > -1 ? String(_loc7_) : _paletteName;
            }
            if(!isNaN(_loc6_) && _loc6_ > -1)
            {
               param1 += "_" + _loc6_;
            }
            return assetCollection.getAssetWithPalette(param1,_loc5_);
         }
         return null;
      }
      
      override protected function getSpriteZOffset(param1:int, param2:int, param3:int) : Number
      {
         if(_SafeStr_4795 == null)
         {
            return 0;
         }
         return _SafeStr_4795.getZOffset(param1,getDirection(param1,param3),param3);
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         if(_headOnly && isNonHeadSprite(param2))
         {
            return null;
         }
         if(_SafeStr_8830 && isSaddleSprite(param2))
         {
            return null;
         }
         var _loc4_:int = spriteCount;
         if(param2 < _loc4_ - 1)
         {
            _loc3_ = getSize(param1);
            if(param2 < _loc4_ - (1 + 1))
            {
               if(param2 >= FurnitureVisualizationData.LAYER_NAMES.length)
               {
                  return null;
               }
               _loc5_ = FurnitureVisualizationData.LAYER_NAMES[param2];
               if(_loc3_ == 1)
               {
                  return type + "_icon_" + _loc5_;
               }
               return type + "_" + _loc3_ + "_" + _loc5_ + "_" + getDirection(param1,param2) + "_" + getFrameNumber(_loc3_,param2);
            }
            return type + "_" + _loc3_ + "_sd_" + getDirection(param1,param2) + "_0";
         }
         return null;
      }
      
      override protected function getSpriteColor(param1:int, param2:int, param3:int) : int
      {
         if(param2 < spriteCount - 1)
         {
            return _color;
         }
         return 16777215;
      }
      
      private function getDirection(param1:int, param2:int) : int
      {
         if(isHeadSprite(param2))
         {
            return _SafeStr_4795.getDirectionValue(param1,_headDirection);
         }
         return direction;
      }
      
      private function isHeadSprite(param1:int) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc2_:Boolean = false;
         if(_headSprites[param1] == null)
         {
            _loc3_ = _SafeStr_4795.getTag(_SafeStr_4728,-1,param1) == "head";
            _loc2_ = _SafeStr_4795.getTag(_SafeStr_4728,-1,param1) == "hair";
            if(_loc3_ || _loc2_)
            {
               _headSprites[param1] = true;
            }
            else
            {
               _headSprites[param1] = false;
            }
         }
         return _headSprites[param1];
      }
      
      private function isNonHeadSprite(param1:int) : Boolean
      {
         var _loc2_:String = null;
         if(_nonHeadSprites[param1] == null)
         {
            if(param1 < spriteCount - (1 + 1))
            {
               _loc2_ = _SafeStr_4795.getTag(_SafeStr_4728,-1,param1);
               if(_loc2_ != null && _loc2_.length > 0 && _loc2_ != "head" && _loc2_ != "hair")
               {
                  _nonHeadSprites[param1] = true;
               }
               else
               {
                  _nonHeadSprites[param1] = false;
               }
            }
            else
            {
               _nonHeadSprites[param1] = true;
            }
         }
         return _nonHeadSprites[param1];
      }
      
      private function isSaddleSprite(param1:int) : Boolean
      {
         if(_saddleSprites[param1] == null)
         {
            if(_SafeStr_4795.getTag(_SafeStr_4728,-1,param1) == "saddle")
            {
               _saddleSprites[param1] = true;
            }
            else
            {
               _saddleSprites[param1] = false;
            }
         }
         return _saddleSprites[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4728 = "_-m1z"
 * @identifier _SafeStr_4795 = "_-23"
 * @identifier _SafeStr_4811 = "_-tt"
 * @identifier _SafeStr_4924 = "_-B2v"
 * @identifier _SafeStr_5294 = "_-51l"
 * @identifier _SafeStr_5847 = "_-HJ"
 * @identifier _SafeStr_6252 = "_-L1F"
 * @identifier _SafeStr_6418 = "_-62m"
 * @identifier _SafeStr_6676 = "_-r18"
 * @identifier _SafeStr_6791 = "_-022"
 * @identifier _SafeStr_7448 = "_-4R"
 * @identifier _SafeStr_7582 = "_-gl"
 * @identifier _SafeStr_7789 = "_-l1A"
 * @identifier _SafeStr_7910 = "_-JB"
 * @identifier _SafeStr_8040 = "_-u11"
 * @identifier _SafeStr_8638 = "_-v1P"
 * @identifier _SafeStr_8830 = "_-V1L"
 * @identifier _SafeStr_8949 = "_-U1D"
 * @identifier _SafeStr_10160 = "_-A1G"
 * @identifier _SafeStr_10683 = "_-61t"
 */
