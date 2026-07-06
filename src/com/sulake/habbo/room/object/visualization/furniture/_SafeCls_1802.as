package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import com.sulake.room.object.visualization.utils._SafeCls_3905;
   import flash.filters.GlowFilter;
   
   public class _SafeCls_1802 extends _SafeCls_1801
   {
      
      private static const FLOATING_ICON_TAG_PREFIX:String = "floating_icon_";
      
      private static const _SafeStr_11652:int = 4;
      
      private static const FLOATING_PIXELS:int = 2;
      
      private static const _SafeStr_11449:int = 1200;
      
      private static const INDIVIDUAL_FLOATING_ENABLED:Boolean = false;
      
      private static const FLOATING_ICON_GLOW_FILTER:Array = [new GlowFilter(16777215,1,2,2,10,1,false,false)];
      
      private static const ICON_POSITIONING:Array = [[],[[0,-68,17,17]],[[16,-70,4,4],[-14,-59,4,4]],[[12,-52,2,2],[-17,-70,3,2],[17,-87,7,2]],[[14,-50,2,2],[-14,-59,2,2],[19,-78,4,2],[-20,-90,4,2]]];
      
      private var _SafeStr_5778:Vector.<_SafeCls_3905> = null;
      
      private var _lastAssetsStr:String = "";
      
      private var _assetNames:Array = [];
      
      private var _SafeStr_8446:Boolean = false;
      
      private var _SafeStr_5165:Array = [];
      
      private var _SafeStr_6021:int = 0;
      
      private var _lastFloatUpdate:int = -1;
      
      public function _SafeCls_1802()
      {
         super();
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc3_:Boolean = super.updateModel(param1);
         var _loc2_:String = object.getModel().getString("furniture_furni_chest_shown_asset_names");
         if(_loc2_ == null || param1 != 64)
         {
            _loc2_ = "";
         }
         if(_lastAssetsStr != _loc2_)
         {
            _lastAssetsStr = _loc2_;
            if(_lastAssetsStr.length == 0)
            {
               _assetNames = [];
            }
            else
            {
               _assetNames = _lastAssetsStr.split(",");
            }
            createIconAssets();
            _loc3_ = true;
         }
         return _loc3_;
      }
      
      override protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         var _loc5_:Boolean = super.updateObject(param1,param2);
         var _loc3_:int = _lastUpdateTime - _lastFloatUpdate;
         if(_loc3_ > 300)
         {
            _loc5_ = true;
            _lastFloatUpdate = _lastUpdateTime;
            _SafeStr_6021 += 1;
            if(_SafeStr_6021 >= 2 * 2)
            {
               _SafeStr_6021 = 0;
            }
         }
         return _loc5_;
      }
      
      override protected function getAdditionalSpriteCount(param1:Number) : int
      {
         return super.getAdditionalSpriteCount(param1) + 4;
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         if(!isFloatingIcon(param2) || param1 != 64)
         {
            return super.getSpriteAssetName(param1,param2);
         }
         var _loc3_:int = param2 - spriteCount + 4;
         if(_loc3_ < 0 || _loc3_ >= _assetNames.length)
         {
            return super.getSpriteAssetName(param1,param2);
         }
         return _assetNames[_loc3_];
      }
      
      private function isFloatingIcon(param1:int) : Boolean
      {
         var _loc2_:int = param1 - spriteCount + 4;
         return _loc2_ >= 0 && _loc2_ < _SafeStr_5165.length;
      }
      
      override protected function reset() : void
      {
         super.reset();
         clearIconAssets();
      }
      
      override protected function createSprites(param1:int) : void
      {
         super.createSprites(param1);
      }
      
      private function clearIconAssets() : void
      {
         _SafeStr_5778 = null;
      }
      
      private function createIconAssets() : void
      {
         var _loc5_:int = 0;
         var _loc8_:String = null;
         var _loc11_:_SafeCls_3904 = null;
         var _loc6_:Array = null;
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc12_:Boolean = false;
         var _loc9_:int = 0;
         var _loc13_:int = 0;
         var _loc7_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc4_:int = 0;
         if(_SafeStr_5778 != null)
         {
            clearIconAssets();
         }
         _SafeStr_5778 = new Vector.<_SafeCls_3905>();
         _SafeStr_5165 = [];
         _SafeStr_8446 = Math.random() < 0.5;
         _SafeStr_6021 = 0;
         _lastFloatUpdate = _lastUpdateTime;
         var _loc3_:int = Math.min(4,_assetNames.length);
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc8_ = getSpriteAssetName(64,spriteCount - 4 + _loc5_);
            _loc11_ = assetCollection.getAsset(_loc8_);
            _SafeStr_5778.push(_loc11_);
            _loc6_ = ICON_POSITIONING[_loc3_][_loc5_];
            _loc2_ = _loc6_[0] + Math.random() * (_loc6_[2] + 1) - _loc6_[2] / 2;
            _loc1_ = _loc6_[1] + Math.random() * (_loc6_[3] + 1) - _loc6_[3] / 2;
            _loc12_ = Math.random() < 0.5;
            _loc9_ = _loc11_?.width;
            _loc13_ = _loc11_?.height;
            _loc7_ = calculateAlphaForYOffset(_loc1_);
            _loc10_ = 0.001 + _loc1_ / 10000;
            _loc4_ = 0;
            _SafeStr_5165.push([_loc2_,_loc1_,_loc12_,_loc9_,_loc13_,_loc7_,_loc10_,_loc4_]);
            _loc5_ += 1;
         }
      }
      
      private function calculateAlphaForYOffset(param1:int) : Number
      {
         var _loc4_:Number = (param1 - -40) / (-100 - -40);
         var _loc3_:Number = 0.9 + (0.4 - 0.9) * _loc4_;
         _loc3_ = Math.max(_loc3_,0.4);
         return Math.min(_loc3_,0.9);
      }
      
      override protected function getAsset(param1:String, param2:int = -1) : _SafeCls_3904
      {
         var _loc3_:int = 0;
         if(isFloatingIcon(param2))
         {
            _loc3_ = param2 - spriteCount + 4;
            if(_SafeStr_5778 == null)
            {
               createIconAssets();
            }
            if(_loc3_ < _SafeStr_5778.length && _SafeStr_5778[_loc3_] != null)
            {
               return _SafeStr_5778[_loc3_];
            }
         }
         return super.getAsset(param1,param2);
      }
      
      override protected function getSpriteTag(param1:int, param2:int, param3:int) : String
      {
         if(isFloatingIcon(param3))
         {
            return "floating_icon_" + (param3 - spriteCount + 4);
         }
         return super.getSpriteTag(param1,param2,param3);
      }
      
      override protected function getSpriteAlpha(param1:int, param2:int, param3:int) : int
      {
         var _loc6_:int = 0;
         var _loc4_:Number = NaN;
         var _loc5_:Number = super.getSpriteAlpha(param1,param2,param3);
         if(isFloatingIcon(param3))
         {
            _loc6_ = param3 - spriteCount + 4;
            _loc4_ = Number(_SafeStr_5165[_loc6_][5]);
            return _loc4_ * _loc5_;
         }
         return _loc5_;
      }
      
      override protected function getSpriteColor(param1:int, param2:int, param3:int) : int
      {
         return super.getSpriteColor(param1,param2,param3);
      }
      
      override protected function getSpriteMouseCapture(param1:int, param2:int, param3:int) : Boolean
      {
         if(isFloatingIcon(param3))
         {
            return false;
         }
         return super.getSpriteMouseCapture(param1,param2,param3);
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc7_:int = 0;
         var _loc6_:Boolean = false;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(isFloatingIcon(param3))
         {
            _loc7_ = param3 - spriteCount + 4;
            _loc6_ = param2 / 2 % 2 == 1;
            _loc4_ = int(_SafeStr_5165[_loc7_][0]);
            _loc5_ = int(_SafeStr_5165[_loc7_][3]);
            if(_SafeStr_8446 != _loc6_)
            {
               _loc4_ = -_loc4_;
            }
            return _loc4_ - _loc5_ / 2;
         }
         return super.getSpriteXOffset(param1,param2,param3);
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         if(isFloatingIcon(param3))
         {
            _loc7_ = param3 - spriteCount + 4;
            _loc5_ = int(_SafeStr_5165[_loc7_][1]);
            _loc8_ = int(_SafeStr_5165[_loc7_][4]);
            _loc6_ = int(_SafeStr_5165[_loc7_][7]);
            _loc4_ = (_SafeStr_6021 + _loc6_) % (2 * 2);
            if(_loc4_ > 2)
            {
               _loc4_ = 2 - (_loc4_ - 2);
            }
            return _loc5_ + _loc8_ / 2 - _loc4_;
         }
         return super.getSpriteYOffset(param1,param2,param3);
      }
      
      override protected function getSpriteZOffset(param1:int, param2:int, param3:int) : Number
      {
         var _loc5_:int = 0;
         var _loc4_:Number = NaN;
         if(isFloatingIcon(param3))
         {
            _loc5_ = param3 - spriteCount + 4;
            return Number(_SafeStr_5165[_loc5_][6]);
         }
         return super.getSpriteZOffset(param1,param2,param3);
      }
      
      override protected function getSpriteInk(param1:int, param2:int, param3:int) : int
      {
         if(isFloatingIcon(param3))
         {
            return 0;
         }
         return super.getSpriteInk(param1,param2,param3);
      }
      
      override protected function getSpriteFilters(param1:int, param2:int, param3:int) : Array
      {
         if(isFloatingIcon(param3))
         {
            return FLOATING_ICON_GLOW_FILTER;
         }
         return super.getSpriteFilters(param1,param2,param3);
      }
      
      override protected function getSpriteFlipH(param1:int, param2:int, param3:int) : Boolean
      {
         var _loc6_:int = 0;
         var _loc5_:Boolean = false;
         var _loc4_:int = 0;
         if(isFloatingIcon(param3))
         {
            _loc6_ = param3 - spriteCount + 4;
            _loc5_ = param2 / 2 % 2 == 1;
            _loc4_ = int(_SafeStr_5165[_loc6_][2]);
            return _SafeStr_8446 != _loc5_ != _loc4_;
         }
         return super.getSpriteFlipH(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1801 = "_-a1b"
 * @identifier _SafeCls_1802 = "_-u0"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeCls_3905 = "_-Gn"
 * @identifier _SafeStr_5165 = "_-r1C"
 * @identifier _SafeStr_5778 = "_-62u"
 * @identifier _SafeStr_6021 = "_-D1J"
 * @identifier _SafeStr_8446 = "_-22J"
 * @identifier _SafeStr_11449 = "_-21S"
 * @identifier _SafeStr_11652 = "_-41N"
 */
