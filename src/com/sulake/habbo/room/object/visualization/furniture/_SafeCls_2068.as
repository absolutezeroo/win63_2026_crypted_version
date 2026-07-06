package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   
   public class _SafeCls_2068 extends AnimatedFurnitureVisualization
   {
      
      private static const BADGE_SPRITE_TAG:String = "BADGE";
      
      private var _SafeStr_6661:String = "";
      
      private var _SafeStr_7000:String = "";
      
      private var _SafeStr_8399:int = -1;
      
      public function _SafeCls_2068()
      {
         super();
      }
      
      override protected function updateModel(param1:Number) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = super.updateModel(param1);
         if(!isNaN(object.getModel().getNumber("furniture_badge_image_status")))
         {
            _loc2_ = object.getModel().getNumber("furniture_badge_image_status") != 0;
            if(_loc2_ && _SafeStr_6661 == "")
            {
               _SafeStr_6661 = object.getModel().getString("furniture_badge_asset_name");
               if(_SafeStr_7000 == "")
               {
                  _SafeStr_7000 = _SafeStr_6661 + "_32";
               }
               if(object.getModel().hasNumber("furniture_badge_visible_in_state"))
               {
                  _SafeStr_8399 = object.getModel().getNumber("furniture_badge_visible_in_state");
               }
               _loc3_ = true;
            }
         }
         return _loc3_;
      }
      
      override protected function getSpriteAssetName(param1:int, param2:int) : String
      {
         var _loc3_:String = getSpriteTag(param1,direction,param2);
         if(_loc3_ != "BADGE" || _SafeStr_8399 != -1 && object.getState(0) != _SafeStr_8399)
         {
            return super.getSpriteAssetName(param1,param2);
         }
         if(param1 == 32)
         {
            return _SafeStr_7000;
         }
         return _SafeStr_6661;
      }
      
      override protected function getSpriteXOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc5_:_SafeCls_3904 = null;
         var _loc4_:int = super.getSpriteXOffset(param1,param2,param3);
         if(getSpriteTag(param1,param2,param3) == "BADGE")
         {
            _loc5_ = getAsset(param1 == 32 ? _SafeStr_7000 : _SafeStr_6661,param3);
            if(param1 == 64)
            {
               _loc4_ += (40 - _loc5_.width) / 2;
               if(param2 == 2 && (type == "china_c24_resolution1" || type == "china_c24_resolution2"))
               {
                  _loc4_ -= 40;
               }
            }
            else
            {
               _loc4_ += (20 - _loc5_.width) / 2;
            }
         }
         return _loc4_;
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         var _loc5_:_SafeCls_3904 = null;
         var _loc4_:int = super.getSpriteYOffset(param1,param2,param3);
         if(getSpriteTag(param1,param2,param3) == "BADGE")
         {
            _loc5_ = getAsset(param1 == 32 ? _SafeStr_7000 : _SafeStr_6661,param3);
            if(param1 == 64)
            {
               _loc4_ += (40 - _loc5_.height) / 2;
            }
            else
            {
               _loc4_ += (20 - _loc5_.height) / 2;
            }
         }
         return _loc4_;
      }
      
      override protected function getLibraryAssetNameForSprite(param1:_SafeCls_3904, param2:IRoomObjectSprite) : String
      {
         if(param2.tag == "BADGE")
         {
            return "%image.library.url%album1584/" + param2.assetName.replace("badge_","") + ".png";
         }
         return super.getLibraryAssetNameForSprite(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2068 = "_-Fv"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_6661 = "_-lt"
 * @identifier _SafeStr_7000 = "_-IX"
 * @identifier _SafeStr_8399 = "_-ed"
 */
