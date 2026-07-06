package com.sulake.habbo.room.object.visualization.furniture
{
   import _SafePkg_1971.JSONDecoder;
   import com.sulake.habbo.room.object.visualization.data.ExtraDataManager;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   
   public class FurnitureExternalImageVisualization extends _SafeCls_1874
   {
      
      private var _SafeStr_9859:Boolean;
      
      private var _SafeStr_6160:String;
      
      private var _SafeStr_8711:String;
      
      private var _SafeStr_5520:String;
      
      private var _SafeStr_8320:Boolean = false;
      
      private var _SafeStr_6900:String = "";
      
      private var _SafeStr_9863:String;
      
      public function FurnitureExternalImageVisualization()
      {
         super();
         hasOutline = true;
      }
      
      override public function setExternalBaseUrls(param1:String, param2:String, param3:Boolean) : void
      {
         _SafeStr_6160 = param1;
         _SafeStr_8711 = param2;
         _SafeStr_9859 = param3;
      }
      
      override protected function getThumbnailURL() : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         if(!object || _SafeStr_6160 == "disabled" || _SafeStr_5520 == "REJECTED")
         {
            return null;
         }
         if(_SafeStr_5520)
         {
            return _SafeStr_5520;
         }
         var _loc1_:String = object.getModel().getString("furniture_data");
         if(_loc1_ == null)
         {
            return null;
         }
         try
         {
            if(object.getType().indexOf("external_image_wallitem_poster") != -1)
            {
               _SafeStr_6900 = "";
            }
            else
            {
               _SafeStr_6900 = "postcards/selfie/";
            }
            _loc2_ = getJsonValue(_loc1_,"id",null);
            if(_loc2_ && _loc2_.length > 0)
            {
               if(!_SafeStr_8320)
               {
                  _SafeStr_9863 = _loc2_;
                  _SafeStr_8320 = true;
                  if(_SafeStr_9859)
                  {
                     ExtraDataManager.requestExtraDataUrl(this);
                  }
                  else
                  {
                     loadExtraData(_loc2_);
                  }
               }
               return null;
            }
            _loc3_ = getJsonValue(_loc1_,"w","url");
            _loc3_ = buildThumbnailUrl(_loc3_,_SafeStr_6900);
         }
         catch(error:Error)
         {
            return null;
         }
         _SafeStr_5520 = _loc3_;
         return _loc3_;
      }
      
      public function getExternalImageUUID() : String
      {
         return _SafeStr_9863;
      }
      
      private function buildThumbnailUrl(param1:String, param2:String) : String
      {
         if(param1 == "REJECTED")
         {
            return param1;
         }
         if(param1.indexOf("http") != 0)
         {
            param1 = _SafeStr_6160 + param2 + param1;
         }
         param1 = param1.replace(".png","_small.png");
         if(param1.indexOf(".png") == -1)
         {
            param1 += "_small.png";
         }
         return param1;
      }
      
      private function getJsonValue(param1:String, param2:String, param3:String) : String
      {
         var _loc5_:Object = new JSONDecoder(param1,false).getValue();
         var _loc4_:String = _loc5_[param2];
         if(_loc4_ == null && param3 != null)
         {
            _loc4_ = _loc5_[param3];
         }
         return _loc4_;
      }
      
      private function loadExtraData(param1:String) : void
      {
         var _loc3_:String = _SafeStr_8711 + param1;
         var _loc2_:URLLoader = new URLLoader(new URLRequest(_loc3_));
         _loc2_.addEventListener("complete",onExtraDataLoaded);
         _loc2_.addEventListener("ioError",onExtraDataError);
         _SafeStr_8320 = true;
      }
      
      private function onExtraDataError(param1:Event) : void
      {
         _SafeCls_51.log("Extra data failed to load " + param1.toString());
      }
      
      private function onExtraDataLoaded(param1:Event) : void
      {
         var _loc2_:String = URLLoader(param1.target).data;
         if(_loc2_.length == 0)
         {
            return;
         }
         var _loc3_:String = getJsonValue(_loc2_,"w","url");
         _SafeStr_5520 = buildThumbnailUrl(_loc3_,_SafeStr_6900);
      }
      
      public function onUrlFromExtraDataService(param1:String) : void
      {
         _SafeStr_5520 = buildThumbnailUrl(param1,_SafeStr_6900);
      }
      
      public function getExtraDataUrl() : String
      {
         return _SafeStr_8711;
      }
      
      override public function dispose() : void
      {
         ExtraDataManager.furnitureDisposed(this);
         super.dispose();
      }
      
      override public function getImage(param1:int, param2:int) : BitmapData
      {
         if(!assetCollection)
         {
            return new BitmapData(1,1,true,0);
         }
         var _loc3_:String = getFullThumbnailAssetName(param2,32);
         if(assetCollection.getAsset(_loc3_) == null && object)
         {
            _loc3_ = object.getType() + "_icon_a";
         }
         if(assetCollection.getAsset(_loc3_) == null)
         {
            return new BitmapData(1,1,true,0);
         }
         var _loc4_:Object = assetCollection.getAsset(_loc3_).asset.content;
         if(!_loc4_)
         {
            return new BitmapData(1,1,true,0);
         }
         return (_loc4_ as BitmapData).clone();
      }
      
      override protected function getLibraryAssetNameForSprite(param1:_SafeCls_3904, param2:IRoomObjectSprite) : String
      {
         return _SafeStr_5520;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1874 = "_-81K"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafePkg_1971 = "_-31o"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_6160 = "_-82h"
 * @identifier _SafeStr_6900 = "_-52H"
 * @identifier _SafeStr_8320 = "_-Y2n"
 * @identifier _SafeStr_8711 = "_-O1L"
 * @identifier _SafeStr_9859 = "_-71L"
 * @identifier _SafeStr_9863 = "_-YE"
 */
