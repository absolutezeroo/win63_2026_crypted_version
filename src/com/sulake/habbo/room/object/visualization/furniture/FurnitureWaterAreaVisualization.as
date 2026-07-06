package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class FurnitureWaterAreaVisualization extends AnimatedFurnitureVisualization
   {
      
      private static const SHORE_SPRITE_TAG:String = "shore";
      
      private var _SafeStr_7527:Boolean = true;
      
      private var _SafeStr_5396:Array = [];
      
      private var _SafeStr_5710:Array = [];
      
      private var _createdInstanceMaskSizes:Array = [];
      
      private var _needsShoreUpdate:Boolean = false;
      
      private var _SafeStr_5754:int = 0;
      
      private var _SafeStr_5712:int = 0;
      
      private var _SafeStr_8643:int = 0;
      
      private var _SafeStr_9595:int = -1;
      
      private var _SafeStr_9602:int = -1;
      
      private var _SafeStr_4637:BitmapData = null;
      
      public function FurnitureWaterAreaVisualization()
      {
         super();
      }
      
      override public function dispose() : void
      {
         if(assetCollection != null)
         {
            for each(var _loc1_ in _createdInstanceMaskSizes)
            {
               ShoreMaskCreatorUtility.disposeInstanceMask(object.getInstanceId(),_loc1_,assetCollection);
            }
            _createdInstanceMaskSizes = [];
         }
         if(_SafeStr_4637 != null)
         {
            _SafeStr_4637.dispose();
            _SafeStr_4637 = null;
         }
         super.dispose();
      }
      
      override protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         if(super.updateObject(param1,param2))
         {
            _needsShoreUpdate = true;
            updateBorderData();
            return true;
         }
         return false;
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = super.updateAnimation(param1);
         if(updateInstanceShoreMask(param1))
         {
            _loc2_ = getShoreSpriteIndex(param1);
            _loc3_ |= 1 << _loc2_;
         }
         return _loc3_;
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         if(param1 == 1 || param2 != getShoreSpriteIndex(param1))
         {
            return super.getSpriteAssetName(param1,param2);
         }
         if(_SafeStr_7527)
         {
            return ShoreMaskCreatorUtility.getInstanceMaskName(object.getInstanceId(),getSize(param1));
         }
         return null;
      }
      
      private function getShoreSpriteIndex(param1:int) : int
      {
         var _loc2_:int = 0;
         if(_SafeStr_9595 == param1 && _SafeStr_9602 == direction)
         {
            return _SafeStr_8643;
         }
         _loc2_ = spriteCount - 1;
         while(_loc2_ >= 0)
         {
            if(getSpriteTag(param1,direction,_loc2_) == "shore")
            {
               _SafeStr_8643 = _loc2_;
               _SafeStr_9595 = param1;
               _SafeStr_9602 = direction;
               return _SafeStr_8643;
            }
            _loc2_--;
         }
         return -1;
      }
      
      private function getShoreAsset(param1:int) : _SafeCls_3904
      {
         var _loc3_:String = super.getSpriteAssetName(param1,getShoreSpriteIndex(param1));
         return assetCollection.getAsset(_loc3_);
      }
      
      private function getInstanceMask(param1:int) : _SafeCls_3904
      {
         var _loc2_:int = getSize(param1);
         var _loc3_:_SafeCls_3904 = ShoreMaskCreatorUtility.getInstanceMask(object.getInstanceId(),_loc2_,assetCollection,getShoreAsset(param1));
         if(_loc3_ != null)
         {
            if(_createdInstanceMaskSizes.indexOf(_loc2_) < 0)
            {
               _createdInstanceMaskSizes.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      private function updateBorderData() : void
      {
         resetBorders();
         var _loc2_:int = object.getState(0);
         var _loc6_:Array = getAreaData();
         var _loc1_:int = _SafeStr_5754 + 2;
         var _loc7_:int = _SafeStr_5712 + 2;
         var _loc3_:int = 0;
         var _loc5_:Array = _loc6_[_loc7_ - 1];
         _loc3_ = _loc1_ - 1;
         while(_loc3_ >= 0)
         {
            if(_loc2_ & 1)
            {
               _loc5_[_loc3_] = true;
            }
            _loc2_ >>= 1;
            _loc3_--;
         }
         _loc3_ = _loc7_ - 2;
         while(_loc3_ >= 1)
         {
            _loc5_ = _loc6_[_loc3_];
            if(_loc2_ & 1)
            {
               _loc5_[_loc1_ - 1] = true;
            }
            _loc2_ >>= 1;
            if(_loc2_ & 1)
            {
               _loc5_[0] = true;
            }
            _loc2_ >>= 1;
            _loc3_--;
         }
         _loc5_ = _loc6_[0];
         _loc3_ = _loc1_ - 1;
         while(_loc3_ >= 0)
         {
            if(_loc2_ & 1)
            {
               _loc5_[_loc3_] = true;
            }
            _loc2_ >>= 1;
            _loc3_--;
         }
         var _loc4_:int = 0;
         _loc4_ = updateTopBorder(_loc6_,_loc4_);
         _loc4_ = updateRightBorder(_loc6_,_loc4_);
         _loc4_ = updateBottomBorder(_loc6_,_loc4_);
         _loc4_ = updateLeftBorder(_loc6_,_loc4_);
         _SafeStr_7527 = false;
         _loc3_ = 0;
         while(_loc3_ < _SafeStr_5396.length)
         {
            if(_SafeStr_5396[_loc3_] == true)
            {
               _SafeStr_7527 = true;
            }
            _loc3_++;
         }
      }
      
      private function updateTopBorder(param1:Array, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = _SafeStr_5754 + 2;
         var _loc6_:Array = param1[0];
         var _loc7_:Array = param1[1];
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         _loc4_ = 1;
         while(_loc4_ < _loc3_ - 1)
         {
            if(_loc6_[_loc4_] == false)
            {
               _SafeStr_5396[param2] = true;
               if(_loc7_[_loc4_ - 1] == false && _loc6_[_loc4_ - 1] == false)
               {
                  _loc8_ = 0;
               }
               else if(_loc6_[_loc4_ - 1] == true)
               {
                  _loc8_ = 2;
               }
               else
               {
                  _loc8_ = 1;
               }
               if(_loc7_[_loc4_ + 1] == false && _loc6_[_loc4_ + 1] == false)
               {
                  _loc5_ = 0;
               }
               else if(_loc6_[_loc4_ + 1] == true)
               {
                  _loc5_ = 2;
               }
               else
               {
                  _loc5_ = 1;
               }
               _SafeStr_5710[param2] = ShoreMaskCreatorUtility.getBorderType(_loc8_,_loc5_);
            }
            param2++;
            _loc4_++;
         }
         return param2;
      }
      
      private function updateRightBorder(param1:Array, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = _SafeStr_5754 + 2;
         var _loc10_:int = _SafeStr_5712 + 2;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc9_:Array = null;
         var _loc7_:Array = null;
         _loc4_ = 1;
         while(_loc4_ < _loc10_ - 1)
         {
            _loc6_ = param1[_loc4_];
            _loc9_ = param1[_loc4_ - 1];
            _loc7_ = param1[_loc4_ + 1];
            if(_loc6_[_loc3_ - 1] == false)
            {
               _SafeStr_5396[param2] = true;
               if(_loc9_[_loc3_ - 2] == false && _loc9_[_loc3_ - 1] == false)
               {
                  _loc8_ = 0;
               }
               else if(_loc9_[_loc3_ - 1] == true)
               {
                  _loc8_ = 2;
               }
               else
               {
                  _loc8_ = 1;
               }
               if(_loc7_[_loc3_ - 2] == false && _loc7_[_loc3_ - 1] == false)
               {
                  _loc5_ = 0;
               }
               else if(_loc7_[_loc3_ - 1] == true)
               {
                  _loc5_ = 2;
               }
               else
               {
                  _loc5_ = 1;
               }
               _SafeStr_5710[param2] = ShoreMaskCreatorUtility.getBorderType(_loc8_,_loc5_);
            }
            param2++;
            _loc4_++;
         }
         return param2;
      }
      
      private function updateBottomBorder(param1:Array, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = _SafeStr_5754 + 2;
         var _loc9_:int = _SafeStr_5712 + 2;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = param1[_loc9_ - 1];
         var _loc8_:Array = param1[_loc9_ - 2];
         _loc4_ = _loc3_ - 2;
         while(_loc4_ >= 1)
         {
            if(_loc6_[_loc4_] == false)
            {
               _SafeStr_5396[param2] = true;
               if(_loc8_[_loc4_ + 1] == false && _loc6_[_loc4_ + 1] == false)
               {
                  _loc7_ = 0;
               }
               else if(_loc6_[_loc4_ + 1] == true)
               {
                  _loc7_ = 2;
               }
               else
               {
                  _loc7_ = 1;
               }
               if(_loc8_[_loc4_ - 1] == false && _loc6_[_loc4_ - 1] == false)
               {
                  _loc5_ = 0;
               }
               else if(_loc6_[_loc4_ - 1] == true)
               {
                  _loc5_ = 2;
               }
               else
               {
                  _loc5_ = 1;
               }
               _SafeStr_5710[param2] = ShoreMaskCreatorUtility.getBorderType(_loc7_,_loc5_);
            }
            param2++;
            _loc4_--;
         }
         return param2;
      }
      
      private function updateLeftBorder(param1:Array, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:int = _SafeStr_5754 + 2;
         var _loc10_:int = _SafeStr_5712 + 2;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc9_:Array = null;
         var _loc7_:Array = null;
         _loc4_ = _loc10_ - 2;
         while(_loc4_ >= 1)
         {
            _loc6_ = param1[_loc4_];
            _loc9_ = param1[_loc4_ + 1];
            _loc7_ = param1[_loc4_ - 1];
            if(_loc6_[0] == false)
            {
               _SafeStr_5396[param2] = true;
               if(_loc9_[1] == false && _loc9_[0] == false)
               {
                  _loc8_ = 0;
               }
               else if(_loc9_[0] == true)
               {
                  _loc8_ = 2;
               }
               else
               {
                  _loc8_ = 1;
               }
               if(_loc7_[1] == false && _loc7_[0] == false)
               {
                  _loc5_ = 0;
               }
               else if(_loc7_[0] == true)
               {
                  _loc5_ = 2;
               }
               else
               {
                  _loc5_ = 1;
               }
               _SafeStr_5710[param2] = ShoreMaskCreatorUtility.getBorderType(_loc8_,_loc5_);
            }
            param2++;
            _loc4_--;
         }
         return param2;
      }
      
      private function resetBorders() : void
      {
         var _loc2_:IRoomObjectModel = null;
         var _loc1_:int = 0;
         if(_SafeStr_5754 == 0 || _SafeStr_5712 == 0)
         {
            if(object == null || object.getModel() == null)
            {
               return;
            }
            _loc2_ = object.getModel();
            _SafeStr_5754 = _loc2_.getNumber("furniture_size_x");
            _SafeStr_5712 = _loc2_.getNumber("furniture_size_y");
         }
         _SafeStr_5396 = [];
         _SafeStr_5710 = [];
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_5754 * 2 + _SafeStr_5712 * 2)
         {
            _SafeStr_5396.push(false);
            _SafeStr_5710.push(1);
            _loc1_++;
         }
      }
      
      private function getAreaData() : Array
      {
         var _loc1_:int = _SafeStr_5754 + 2;
         var _loc5_:int = _SafeStr_5712 + 2;
         var _loc6_:Array = [];
         var _loc4_:Array = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc4_ = [];
            _loc2_ = _loc1_ - 1;
            while(_loc2_ >= 0)
            {
               _loc4_.push(false);
               _loc2_--;
            }
            _loc6_.push(_loc4_);
            _loc3_++;
         }
         _loc3_ = 1;
         while(_loc3_ < _loc5_ - 1)
         {
            _loc4_ = _loc6_[_loc3_];
            _loc2_ = 1;
            while(_loc2_ < _loc1_ - 1)
            {
               _loc4_[_loc2_] = true;
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc6_;
      }
      
      private function initializeShoreMasks(param1:Number) : Boolean
      {
         return ShoreMaskCreatorUtility.initializeShoreMasks(getSize(param1),assetCollection,getShoreAsset(param1));
      }
      
      private function createShoreMask(param1:int, param2:int, param3:Number) : BitmapData
      {
         if(_SafeStr_4637 == null || _SafeStr_4637.width < param1 || _SafeStr_4637.height < param2)
         {
            if(_SafeStr_4637 != null)
            {
               _SafeStr_4637.dispose();
            }
            _SafeStr_4637 = ShoreMaskCreatorUtility.createEmptyMask(param1,param2);
         }
         return ShoreMaskCreatorUtility.createShoreMask2x2(_SafeStr_4637,getSize(param3),_SafeStr_5396,_SafeStr_5710,assetCollection);
      }
      
      private function updateInstanceShoreMask(param1:Number) : Boolean
      {
         var _loc3_:BitmapData = null;
         var _loc6_:BitmapData = null;
         var _loc2_:_SafeCls_3904 = null;
         var _loc4_:BitmapData = null;
         if(!_needsShoreUpdate)
         {
            return false;
         }
         var _loc5_:_SafeCls_3904 = getInstanceMask(param1);
         if(_loc5_ != null && _loc5_.asset != null && initializeShoreMasks(param1))
         {
            _loc3_ = _loc5_.asset.content as BitmapData;
            if(_loc3_ != null)
            {
               _loc6_ = createShoreMask(_loc3_.width,_loc3_.height,param1);
               _loc2_ = getShoreAsset(param1);
               if(_loc2_ != null && _loc2_.asset != null)
               {
                  _loc4_ = _loc2_.asset.content as BitmapData;
                  if(_loc4_ != null)
                  {
                     _loc3_.fillRect(_loc3_.rect,0);
                     _loc3_.copyPixels(_loc4_,_loc4_.rect,new Point(0,0),_loc6_,new Point(0,0),true);
                  }
                  _needsShoreUpdate = false;
               }
            }
            return true;
         }
         return false;
      }
      
      override protected function setAnimation(param1:int) : void
      {
         super.setAnimation(0);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4637 = "_-2z"
 * @identifier _SafeStr_5396 = "_-U1O"
 * @identifier _SafeStr_5710 = "_-51C"
 * @identifier _SafeStr_5712 = "_-yy"
 * @identifier _SafeStr_5754 = "_-OZ"
 * @identifier _SafeStr_7527 = "_-Es"
 * @identifier _SafeStr_8643 = "_-B1u"
 * @identifier _SafeStr_9595 = "_-a0"
 * @identifier _SafeStr_9602 = "_-O1s"
 */
