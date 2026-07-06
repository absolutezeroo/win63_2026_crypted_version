package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.habbo.utils.StringBuffer;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import com.sulake.room.object.visualization.RoomObjectSpriteVisualization;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import com.sulake.room.utils.IRoomGeometry;
   import flash.display.BitmapData;
   
   public class FurnitureVisualization extends RoomObjectSpriteVisualization
   {
      
      private static var _SafeStr_6172:StringBuffer;
      
      private static var _SafeStr_5046:Array;
      
      protected static const Z_MULTIPLIER:Number = Math.sqrt(0.5);
      
      private const _SafeStr_10632:int = 41;
      
      protected var _lastUpdateTime:int = -1000;
      
      private var _SafeStr_4615:int;
      
      private var _SafeStr_9672:Number = NaN;
      
      private var _selectedColor:int = -1;
      
      protected var _SafeStr_6252:Number = 1;
      
      private var _SafeStr_8292:String = null;
      
      private var _SafeStr_8594:Boolean = false;
      
      private var _SafeStr_4556:FurnitureVisualizationData = null;
      
      private var _SafeStr_4778:String = "";
      
      private var _assetNames:Array = [];
      
      private var _assetNamesFrame:Array = [];
      
      private var _SafeStr_8890:Number = 0;
      
      private var _SafeStr_8625:int = -1;
      
      private var _SafeStr_9722:int = -1;
      
      private var _SafeStr_5298:Array = [];
      
      private var _SafeStr_5183:Array = [];
      
      private var _spriteColors:Array = [];
      
      private var _SafeStr_5243:Array = [];
      
      private var _SafeStr_5303:Array = [];
      
      private var _SafeStr_5332:Array = [];
      
      private var _spriteMouseCaptures:Array = [];
      
      private var _SafeStr_5277:Array = [];
      
      protected var _SafeStr_5847:Boolean = true;
      
      protected var _SafeStr_5696:int = 0;
      
      protected var _SafeStr_8070:int = -1;
      
      private var _updatedLayers:int = 0;
      
      private var _SafeStr_10098:Number = 0;
      
      private var _SafeStr_8634:Boolean = false;
      
      private var _SafeStr_7741:Boolean = false;
      
      private var _filters:Array = null;
      
      private var _SafeStr_7735:Boolean = false;
      
      private var _SafeStr_8385:Boolean = false;
      
      public function FurnitureVisualization()
      {
         super();
         reset();
         if(!_SafeStr_6172)
         {
            _SafeStr_6172 = new StringBuffer();
            _SafeStr_5046 = [];
            _SafeStr_5046[0] = null;
            _SafeStr_5046[1] = "_";
            _SafeStr_5046[2] = null;
            _SafeStr_5046[3] = "_";
            _SafeStr_5046[4] = null;
            _SafeStr_5046[5] = "_";
            _SafeStr_5046[6] = null;
            _SafeStr_5046[7] = "_";
         }
      }
      
      private static function concatListWillEqual(param1:Array, param2:Array, param3:Array) : Boolean
      {
         var _loc4_:int = 0;
         if(param3 == null)
         {
            return false;
         }
         if(param1.length + param2.length != param3.length)
         {
            return false;
         }
         _loc4_ = 0;
         while(_loc4_ < param1.length)
         {
            if(param1[_loc4_] !== param3[_loc4_])
            {
               return false;
            }
            _loc4_++;
         }
         _loc4_ = 0;
         while(_loc4_ < param2.length)
         {
            if(param2[_loc4_] !== param3[param1.length + _loc4_])
            {
               return false;
            }
            _loc4_++;
         }
         return true;
      }
      
      protected function set direction(param1:int) : void
      {
         _SafeStr_4615 = param1;
      }
      
      protected function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      protected function get type() : String
      {
         return _SafeStr_4778;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_4556 = null;
         _assetNames = null;
         _assetNamesFrame = null;
         _SafeStr_5298 = null;
         _SafeStr_5183 = null;
         _spriteColors = null;
         _SafeStr_5243 = null;
         _SafeStr_5303 = null;
         _SafeStr_5332 = null;
         _spriteMouseCaptures = null;
         _SafeStr_5277 = null;
         _filters = null;
      }
      
      override protected function reset() : void
      {
         super.reset();
         direction = -1;
         _SafeStr_4556 = null;
         _assetNames = _assetNames.length > 0 ? [] : _assetNames;
         _assetNamesFrame = _assetNamesFrame.length > 0 ? [] : _assetNamesFrame;
         _SafeStr_5298 = _SafeStr_5298.length > 0 ? [] : _SafeStr_5298;
         _SafeStr_5183 = _SafeStr_5183.length > 0 ? [] : _SafeStr_5183;
         _spriteColors = _spriteColors.length > 0 ? [] : _spriteColors;
         _SafeStr_5243 = _SafeStr_5243.length > 0 ? [] : _SafeStr_5243;
         _SafeStr_5303 = _SafeStr_5303.length > 0 ? [] : _SafeStr_5303;
         _SafeStr_5332 = _SafeStr_5332.length > 0 ? [] : _SafeStr_5332;
         _spriteMouseCaptures = _spriteMouseCaptures.length > 0 ? [] : _spriteMouseCaptures;
         _SafeStr_5277 = _SafeStr_5277.length > 0 ? [] : _SafeStr_5277;
         clearSprites();
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         reset();
         if(param1 == null || !(param1 is FurnitureVisualizationData))
         {
            return false;
         }
         _SafeStr_4556 = param1 as FurnitureVisualizationData;
         _SafeStr_4778 = _SafeStr_4556.getType();
         return true;
      }
      
      override public function update(param1:IRoomGeometry, param2:int, param3:Boolean, param4:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param2 < _lastUpdateTime + 41)
         {
            return;
         }
         _lastUpdateTime += 41;
         if(_lastUpdateTime + 41 < param2)
         {
            _lastUpdateTime = param2 - 41;
         }
         var _loc5_:Boolean = false;
         var _loc6_:Number = param1.scale;
         if(updateObject(_loc6_,param1.direction.x))
         {
            _loc5_ = true;
         }
         if(updateModel(_loc6_))
         {
            _loc5_ = true;
         }
         if(_SafeStr_7741)
         {
            _loc5_ = true;
            _SafeStr_7741 = false;
         }
         if(_SafeStr_7735)
         {
            _loc5_ = true;
            _SafeStr_7735 = false;
         }
         var _loc7_:int = 0;
         if(param4)
         {
            _updatedLayers |= updateAnimation(_loc6_);
         }
         else
         {
            _loc7_ = updateAnimation(_loc6_) | _updatedLayers;
            _updatedLayers = 0;
         }
         if(_loc5_ || _loc7_ != 0)
         {
            updateSprites(_loc6_,_loc5_,_loc7_);
            _SafeStr_4728 = _loc6_;
            increaseUpdateId();
         }
      }
      
      protected function updateSprites(param1:int, param2:Boolean, param3:int) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         if(_SafeStr_5696 != spriteCount)
         {
            createSprites(_SafeStr_5696);
         }
         if(param2)
         {
            _loc5_ = spriteCount - 1;
            while(_loc5_ >= 0)
            {
               updateSprite(param1,_loc5_);
               _loc5_--;
            }
         }
         else
         {
            _loc4_ = 0;
            while(param3 > 0)
            {
               if(param3 & 1)
               {
                  updateSprite(param1,_loc4_);
               }
               _loc4_++;
               param3 >>= 1;
            }
         }
         _SafeStr_5847 = false;
      }
      
      protected function updateSprite(param1:int, param2:int) : void
      {
         var _loc7_:_SafeCls_3904 = null;
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         var _loc5_:String = getSpriteAssetName(param1,param2);
         var _loc6_:IRoomObjectSprite = getSprite(param2);
         if(_loc6_ != null && _loc5_ != null)
         {
            _loc7_ = getAsset(_loc5_,param2);
            if(_loc7_ != null && _loc7_.asset != null)
            {
               _loc6_.visible = true;
               _loc6_.objectType = _SafeStr_4778;
               _loc6_.asset = _loc7_.asset.content as BitmapData;
               if(_loc7_.asset.content == null)
               {
                  _SafeStr_4811 = _SafeStr_4811 + 1;
               }
               _loc6_.flipH = _loc7_.flipH;
               _loc6_.flipV = _loc7_.flipV;
               _loc6_.direction = _SafeStr_4615;
               _loc3_ = 0;
               if(param2 != _SafeStr_8070)
               {
                  _loc6_.tag = getSpriteTag(param1,_SafeStr_4615,param2);
                  _loc6_.alpha = getSpriteAlpha(param1,_SafeStr_4615,param2);
                  _loc6_.color = getSpriteColor(param1,param2,_selectedColor);
                  _loc6_.offsetX = _loc7_.offsetX + getSpriteXOffset(param1,_SafeStr_4615,param2);
                  _loc6_.offsetY = _loc7_.offsetY + getSpriteYOffset(param1,_SafeStr_4615,param2);
                  _loc6_.alphaTolerance = getSpriteMouseCapture(param1,_SafeStr_4615,param2) ? 128 : 256;
                  _loc6_.blendMode = getBlendMode(getSpriteInk(param1,_SafeStr_4615,param2));
                  if(getSpriteFlipH(param1,_SafeStr_4615,param2))
                  {
                     _loc6_.flipH = !_loc6_.flipH;
                  }
                  if(_SafeStr_8385 && _loc6_.tag == "invisible")
                  {
                     _loc6_.alpha = 0;
                     _loc6_.alphaTolerance = 256;
                  }
                  _loc3_ = getSpriteZOffset(param1,_SafeStr_4615,param2);
                  _loc3_ -= param2 * 0.001;
               }
               else
               {
                  _loc6_.offsetX = _loc7_.offsetX;
                  _loc6_.offsetY = _loc7_.offsetY + getSpriteYOffset(param1,_SafeStr_4615,param2);
                  _loc4_ = 48;
                  _loc4_ = _loc4_ * _SafeStr_6252;
                  _loc6_.alpha = _loc4_;
                  _loc6_.alphaTolerance = 256;
                  _loc3_ = 1;
               }
               if(_SafeStr_8634)
               {
                  _loc6_.alpha *= 0.2;
               }
               _loc3_ *= Z_MULTIPLIER;
               _loc6_.relativeDepth = _loc3_;
               _loc6_.assetName = _loc7_.assetName;
               _loc6_.libraryAssetName = getLibraryAssetNameForSprite(_loc7_,_loc6_);
               _loc6_.assetPosture = getPostureForAssetFile(param1,_loc7_.libraryAssetName);
               _loc6_.clickHandling = _SafeStr_8594;
               updateSpriteFilters(param1,_loc6_,param2);
            }
            else
            {
               resetSprite(_loc6_,param2);
            }
         }
         else if(_loc6_ != null)
         {
            resetSprite(_loc6_,param2);
         }
      }
      
      private function updateSpriteFilters(param1:int, param2:IRoomObjectSprite, param3:int) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         if(param2.blendMode != "add")
         {
            _loc4_ = getSpriteFilters(param1,_SafeStr_4615,param3);
            if(_loc4_ == null)
            {
               param2.filters = _filters;
            }
            else if(_filters == null)
            {
               param2.filters = _loc4_;
            }
            else
            {
               if(concatListWillEqual(_filters,_loc4_,param2.filters))
               {
                  return;
               }
               _loc5_ = _filters.concat(_loc4_);
               param2.filters = _loc5_;
            }
         }
         else if(param2.filters != null)
         {
            param2.filters = null;
         }
      }
      
      protected function getLibraryAssetNameForSprite(param1:_SafeCls_3904, param2:IRoomObjectSprite) : String
      {
         return param1.libraryAssetName;
      }
      
      private function resetSprite(param1:IRoomObjectSprite, param2:int) : void
      {
         param1.asset = null;
         param1.assetName = "";
         param1.assetPosture = null;
         param1.alpha = 0;
         param1.tag = "";
         param1.flipH = false;
         param1.flipV = false;
         param1.offsetX = 0;
         param1.offsetY = 0;
         param1.relativeDepth = 0;
         param1.clickHandling = false;
         if(_SafeStr_5847)
         {
            delete _SafeStr_5183[param2];
         }
      }
      
      protected function getBlendMode(param1:int) : String
      {
         var _loc2_:String = "normal";
         switch(param1)
         {
            case 1:
               _loc2_ = "add";
               break;
            case 2:
               _loc2_ = "subtract";
               break;
            case 3:
               _loc2_ = "darken";
               break;
            case 4:
               _loc2_ = "difference";
               break;
            case 5:
               _loc2_ = "multiply";
               break;
            case 6:
               _loc2_ = "invert";
               break;
            case 7:
               _loc2_ = "screen";
         }
         return _loc2_;
      }
      
      protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc5_:int = 0;
         var _loc3_:IRoomObject = object;
         if(_loc3_ == null)
         {
            return false;
         }
         if(_SafeStr_6407 != _loc3_.getUpdateID() || param1 != _SafeStr_4728 || param2 != _SafeStr_9672)
         {
            _loc4_ = _loc3_.getDirection().x - (param2 + 135);
            _loc4_ = (_loc4_ % 360 + 360) % 360;
            if(_SafeStr_4556 != null)
            {
               direction = _loc5_ = _SafeStr_4556.getDirectionValue(param1,_loc4_);
            }
            _SafeStr_6407 = _loc3_.getUpdateID();
            _SafeStr_9672 = param2;
            _SafeStr_4728 = param1;
            updateAssetAndSpriteCache(param1,_SafeStr_4615);
            return true;
         }
         return false;
      }
      
      protected function updateModel(param1:Number) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc5_:Boolean = false;
         var _loc2_:IRoomObject = object;
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc3_:IRoomObjectModel = _loc2_.getModel();
         if(_loc3_ == null)
         {
            return false;
         }
         if(_SafeStr_4811 != _loc3_.getUpdateID())
         {
            _selectedColor = _loc3_.getNumber("furniture_color");
            _loc4_ = _loc3_.getNumber("furniture_alpha_multiplier");
            if(isNaN(_loc4_))
            {
               _loc4_ = 1;
            }
            if(_loc4_ != _SafeStr_6252)
            {
               _SafeStr_6252 = _loc4_;
               _SafeStr_5847 = true;
            }
            _loc5_ = _loc3_.getNumber("furniture_invisible_layer") > 0;
            if(_loc5_ != _SafeStr_8385)
            {
               _SafeStr_8385 = _loc5_;
               _SafeStr_5847 = true;
            }
            _SafeStr_8292 = getAdClickUrl(_loc3_);
            _SafeStr_8594 = _SafeStr_8292 != null && _SafeStr_8292 != "" && _SafeStr_8292.indexOf("http") == 0;
            _SafeStr_10098 = _loc3_.getNumber("furniture_lift_amount");
            _SafeStr_4811 = _loc3_.getUpdateID();
            return true;
         }
         return false;
      }
      
      protected function getAdClickUrl(param1:IRoomObjectModel) : String
      {
         return param1.getString("furniture_ad_url");
      }
      
      protected function updateAnimation(param1:Number) : int
      {
         return 0;
      }
      
      private function updateAssetAndSpriteCache(param1:Number, param2:int) : void
      {
         if(_SafeStr_9722 != param2 || _SafeStr_8890 != param1)
         {
            _assetNames = [];
            _assetNamesFrame = [];
            _SafeStr_5298 = [];
            _SafeStr_5183 = [];
            _spriteColors = [];
            _SafeStr_5243 = [];
            _SafeStr_5303 = [];
            _SafeStr_5332 = [];
            _spriteMouseCaptures = [];
            _SafeStr_5277 = [];
            _SafeStr_9722 = param2;
            _SafeStr_8890 = param1;
            _SafeStr_8625 = getSize(param1);
            updateLayerCount(_SafeStr_4556.getLayerCount(param1) + getAdditionalSpriteCount(param1),param1);
         }
      }
      
      protected function updateLayerCount(param1:int, param2:Number) : void
      {
         _SafeStr_5696 = param1;
         _SafeStr_8070 = _SafeStr_5696 - getAdditionalSpriteCount(param2);
      }
      
      protected function getAdditionalSpriteCount(param1:Number) : int
      {
         return 1;
      }
      
      protected function getFrameNumber(param1:int, param2:int) : int
      {
         return 0;
      }
      
      protected function getPostureForAssetFile(param1:int, param2:String) : String
      {
         return null;
      }
      
      protected function getAsset(param1:String, param2:int = -1) : _SafeCls_3904
      {
         var _loc3_:* = null;
         if(assetCollection != null)
         {
            return assetCollection.getAsset(param1);
         }
         return null;
      }
      
      protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         if(_SafeStr_4556 == null || param2 >= FurnitureVisualizationData.LAYER_NAMES.length)
         {
            return "";
         }
         var _loc4_:String = _assetNames[param2];
         var _loc3_:Boolean = Boolean(_assetNamesFrame[param2]);
         if(_loc4_ == null || _loc4_.length == 0)
         {
            _loc4_ = getSpriteAssetNameWithoutFrame(param1,param2,true);
            _loc3_ = _SafeStr_8625 != 1;
         }
         if(_loc3_)
         {
            _loc4_ += getFrameNumber(param1,param2);
         }
         return _loc4_;
      }
      
      protected function getSpriteAssetNameWithoutFrame(param1:int, param2:int, param3:Boolean) : String
      {
         var _loc7_:String = null;
         var _loc4_:int = param3 ? _SafeStr_8625 : getSize(param1);
         var _loc5_:Boolean = _loc4_ == 1;
         if(param2 != _SafeStr_8070)
         {
            _loc7_ = FurnitureVisualizationData.LAYER_NAMES[param2];
         }
         else
         {
            _loc7_ = "sd";
         }
         if(_loc5_)
         {
            return _SafeStr_4778 + "_icon_" + _loc7_;
         }
         _SafeStr_5046[0] = _SafeStr_4778;
         _SafeStr_5046[2] = _loc4_;
         _SafeStr_5046[4] = _loc7_;
         _SafeStr_5046[6] = _SafeStr_4615;
         _SafeStr_6172.length = 0;
         _SafeStr_6172.appendStringArray(_SafeStr_5046);
         var _loc6_:String = _SafeStr_6172.toString();
         if(param3)
         {
            _assetNames[param2] = _loc6_;
            _assetNamesFrame[param2] = !_loc5_;
         }
         return _loc6_;
      }
      
      protected function getSpriteTag(param1:int, param2:int, param3:int) : String
      {
         if(_SafeStr_5298[param3] != null)
         {
            return _SafeStr_5298[param3];
         }
         if(_SafeStr_4556 == null)
         {
            return "";
         }
         var _loc4_:String = _SafeStr_4556.getTag(param1,param2,param3);
         _SafeStr_5298[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteFilters(param1:int, param2:int, param3:int) : Array
      {
         return null;
      }
      
      protected function getSpriteAlpha(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_5183[param3] != null && !_SafeStr_5847)
         {
            return _SafeStr_5183[param3];
         }
         if(_SafeStr_4556 == null)
         {
            return 255;
         }
         var _loc4_:int = _SafeStr_4556.getAlpha(param1,param2,param3);
         _loc4_ = _loc4_ * _SafeStr_6252;
         _SafeStr_5183[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteColor(param1:int, param2:int, param3:int) : int
      {
         if(_spriteColors[param2] != null)
         {
            return _spriteColors[param2];
         }
         if(_SafeStr_4556 == null)
         {
            return 16777215;
         }
         var _loc4_:int = _SafeStr_4556.getColor(param1,param2,param3);
         _spriteColors[param2] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_5243[param3] != null)
         {
            return _SafeStr_5243[param3];
         }
         if(_SafeStr_4556 == null)
         {
            return 0;
         }
         var _loc4_:int = _SafeStr_4556.getXOffset(param1,param2,param3);
         _SafeStr_5243[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = 0;
         if(param3 != _SafeStr_8070)
         {
            if(_SafeStr_5303[param3] != null)
            {
               return _SafeStr_5303[param3];
            }
            if(_SafeStr_4556 != null)
            {
               _loc4_ = _SafeStr_4556.getYOffset(param1,param2,param3);
               _SafeStr_5303[param3] = _loc4_;
               return _loc4_;
            }
            return 0;
         }
         return Math.ceil(_SafeStr_10098 * (param1 / 2));
      }
      
      protected function getSpriteMouseCapture(param1:int, param2:int, param3:int) : Boolean
      {
         if(_spriteMouseCaptures[param3] != null)
         {
            return _spriteMouseCaptures[param3];
         }
         if(_SafeStr_4556 == null)
         {
            return true;
         }
         var _loc4_:Boolean = !_SafeStr_4556.getIgnoreMouse(param1,param2,param3);
         _spriteMouseCaptures[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteInk(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_5277[param3] != null)
         {
            return _SafeStr_5277[param3];
         }
         if(_SafeStr_4556 == null)
         {
            return 0;
         }
         var _loc4_:int = _SafeStr_4556.getInk(param1,param2,param3);
         _SafeStr_5277[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteZOffset(param1:int, param2:int, param3:int) : Number
      {
         if(_SafeStr_5332[param3] != null)
         {
            return _SafeStr_5332[param3];
         }
         if(_SafeStr_4556 == null)
         {
            return 0;
         }
         var _loc4_:Number = _SafeStr_4556.getZOffset(param1,param2,param3);
         _SafeStr_5332[param3] = _loc4_;
         return _loc4_;
      }
      
      protected function getSpriteFlipH(param1:int, param2:int, param3:int) : Boolean
      {
         return false;
      }
      
      protected function getSize(param1:int) : int
      {
         if(_SafeStr_4556 != null)
         {
            return _SafeStr_4556.getSize(param1);
         }
         return param1;
      }
      
      protected function get data() : FurnitureVisualizationData
      {
         return _SafeStr_4556;
      }
      
      public function set lookThrough(param1:Boolean) : *
      {
         if(_SafeStr_8634 != param1)
         {
            _SafeStr_7741 = true;
            _SafeStr_8634 = param1;
         }
      }
      
      public function set filters(param1:Array) : *
      {
         _filters = param1;
         _SafeStr_7735 = true;
      }
      
      public function get filters() : Array
      {
         return _filters;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4728 = "_-m1z"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4811 = "_-tt"
 * @identifier _SafeStr_5046 = "_-R2p"
 * @identifier _SafeStr_5183 = "_-A1y"
 * @identifier _SafeStr_5243 = "_-R2V"
 * @identifier _SafeStr_5277 = "_-619"
 * @identifier _SafeStr_5298 = "_-G2g"
 * @identifier _SafeStr_5303 = "_-yh"
 * @identifier _SafeStr_5332 = "_-82J"
 * @identifier _SafeStr_5696 = "_-c1x"
 * @identifier _SafeStr_5847 = "_-HJ"
 * @identifier _SafeStr_6172 = "_-qs"
 * @identifier _SafeStr_6252 = "_-L1F"
 * @identifier _SafeStr_6407 = "_-W2j"
 * @identifier _SafeStr_7735 = "_-E2M"
 * @identifier _SafeStr_7741 = "_-92c"
 * @identifier _SafeStr_8070 = "_-Q1m"
 * @identifier _SafeStr_8292 = "_-Iu"
 * @identifier _SafeStr_8385 = "_-VG"
 * @identifier _SafeStr_8594 = "_-Y11"
 * @identifier _SafeStr_8625 = "_-17"
 * @identifier _SafeStr_8634 = "_-81P"
 * @identifier _SafeStr_8890 = "_-02B"
 * @identifier _SafeStr_9672 = "_-ya"
 * @identifier _SafeStr_9722 = "_-x1R"
 * @identifier _SafeStr_10098 = "_-r1F"
 * @identifier _SafeStr_10632 = "_-GX"
 */
