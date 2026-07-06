package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.IRoomObjectVisualizationData;
   import flash.utils.Dictionary;
   
   public class FurnitureMannequinVisualization extends FurnitureVisualization implements _SafeCls_67
   {
      
      private static const AVATAR_IMAGE_SPRITE_TAG:String = "avatar_image";
      
      private static var _customPlaceholders:Dictionary;
      
      private static var _SafeStr_6498:int;
      
      private const MANNEQUIN_BODY:String = "hd-99999-99998";
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _SafeStr_4751:int;
      
      private var _needsUpdate:Boolean = false;
      
      private var _dynamicAssetName:String;
      
      private var _SafeStr_4556:AvatarFurnitureVisualizationData;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function FurnitureMannequinVisualization()
      {
         super();
         _SafeStr_6498 = _SafeStr_6498 + 1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      override public function dispose() : void
      {
         if(!_SafeStr_5769)
         {
            _SafeStr_4556 = null;
            _SafeStr_5769 = true;
            if(_dynamicAssetName && assetCollection)
            {
               clearDynamicSpriteAssets();
               assetCollection.disposeAsset(_dynamicAssetName);
               _dynamicAssetName = null;
            }
            super.dispose();
            _SafeStr_6498 = _SafeStr_6498 - 1;
            if(_SafeStr_6498 == 0 && _customPlaceholders)
            {
               for each(var _loc1_ in _customPlaceholders)
               {
                  _loc1_.dispose();
               }
               _customPlaceholders = null;
            }
         }
      }
      
      override public function initialize(param1:IRoomObjectVisualizationData) : Boolean
      {
         _SafeStr_4556 = param1 as AvatarFurnitureVisualizationData;
         super.initialize(param1);
         return true;
      }
      
      override protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:Boolean = super.updateObject(param1,param2);
         if(_loc3_)
         {
            if(_SafeStr_4751 != param1)
            {
               _SafeStr_4751 = param1;
               addAvatarAsset();
            }
         }
         return _loc3_;
      }
      
      private function addAvatarAsset(param1:Boolean = false) : void
      {
         var _loc3_:_SafeCls_1793 = null;
         var _loc2_:_SafeCls_1793 = null;
         if(!isAvatarAssetReady() || param1)
         {
            _loc3_ = _SafeStr_4556.getAvatar(_SafeStr_5551,_SafeStr_4751,_SafeStr_4645,this);
            if(_loc3_)
            {
               if(_loc3_.isPlaceholder())
               {
                  _loc3_.dispose();
                  _loc2_ = getCustomPlaceholder(_SafeStr_4751);
                  _loc2_.setDirection("full",direction);
                  assetCollection.addAsset(getAvatarAssetName(),_loc2_.getImage("full",true),true);
                  _needsUpdate = true;
                  return;
               }
               _loc3_.setDirection("full",direction);
               if(_dynamicAssetName)
               {
                  clearDynamicSpriteAssets();
                  assetCollection.disposeAsset(_dynamicAssetName);
               }
               assetCollection.addAsset(getAvatarAssetName(),_loc3_.getImage("full",true),true);
               _dynamicAssetName = getAvatarAssetName();
               _needsUpdate = true;
               _loc3_.dispose();
            }
         }
      }
      
      private function clearDynamicSpriteAssets() : void
      {
         var _loc2_:int = 0;
         var _loc1_:IRoomObjectSprite = null;
         _loc2_ = 0;
         while(_loc2_ < spriteCount)
         {
            _loc1_ = getSprite(_loc2_);
            if(_loc1_ != null && _loc1_.assetName == _dynamicAssetName)
            {
               _loc1_.asset = null;
            }
            _loc2_++;
         }
      }
      
      override public function getSpriteList() : Array
      {
         var _loc1_:_SafeCls_1793 = _SafeStr_4556.getAvatar(_SafeStr_5551,_SafeStr_4751,_SafeStr_4645,this);
         if(_loc1_ == null)
         {
            return super.getSpriteList();
         }
         _loc1_.setDirection("full",direction);
         return _loc1_.getServerRenderData();
      }
      
      private function getCustomPlaceholder(param1:int) : _SafeCls_1793
      {
         if(!_customPlaceholders)
         {
            _customPlaceholders = new Dictionary();
         }
         var _loc2_:_SafeCls_1793 = _customPlaceholders[param1];
         if(_loc2_ == null)
         {
            _loc2_ = _SafeStr_4556.getAvatar("hd-99999-99998",param1,null,null);
            _customPlaceholders[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc3_:IRoomObject = null;
         var _loc4_:IRoomObjectModel = null;
         var _loc2_:String = null;
         var _loc5_:Boolean = super.updateModel(param1);
         if(_loc5_)
         {
            _loc3_ = object;
            if(_loc3_ != null)
            {
               _loc4_ = _loc3_.getModel();
               if(_loc4_ != null)
               {
                  _loc2_ = _loc4_.getString("furniture_mannequin_figure");
                  if(_loc2_)
                  {
                     _SafeStr_4645 = _loc4_.getString("furniture_mannequin_gender");
                     _SafeStr_5551 = _loc2_ + "." + "hd-99999-99998";
                     addAvatarAsset();
                  }
               }
            }
         }
         if(!_loc5_)
         {
            _loc5_ = _needsUpdate;
         }
         _needsUpdate = false;
         return _loc5_;
      }
      
      private function isAvatarAssetReady() : Boolean
      {
         return _SafeStr_5551 && getAsset(getAvatarAssetName()) != null;
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         var _loc3_:String = getSpriteTag(param1,direction,param2);
         if(_SafeStr_5551 != null && _loc3_ == "avatar_image" && isAvatarAssetReady())
         {
            return getAvatarAssetName();
         }
         return super.getSpriteAssetName(param1,param2);
      }
      
      private function getAvatarAssetName() : String
      {
         var _loc1_:IRoomObject = object;
         if(!_loc1_)
         {
            return null;
         }
         return "mannequin_" + _SafeStr_5551 + "_" + _SafeStr_4751 + "_" + direction + "_" + _loc1_.getId();
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(param1 == _SafeStr_5551)
         {
            addAvatarAsset(true);
         }
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = getSpriteTag(param1,param2,param3);
         if(_loc4_ == "avatar_image" && isAvatarAssetReady())
         {
            return -getSprite(param3).width / 2;
         }
         return super.getSpriteXOffset(param1,param2,param3);
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:String = getSpriteTag(param1,param2,param3);
         if(_loc4_ == "avatar_image" && isAvatarAssetReady())
         {
            return -getSprite(param3).height;
         }
         return super.getSpriteYOffset(param1,param2,param3);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6498 = "_-Z1y"
 */
