package com.sulake.habbo.navigator.mainview
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.navigator._SafeCls_94;
   import flash.display.BitmapData;
   import flash.net.URLRequest;
   
   public class OfficialRoomImageLoader implements _SafeCls_47
   {
      
      private var _navigator:_SafeCls_94;
      
      private var _SafeStr_6712:String;
      
      private var _SafeStr_5520:String;
      
      private var _SafeStr_5565:_SafeCls_2133;
      
      private var _disposed:Boolean;
      
      public function OfficialRoomImageLoader(param1:_SafeCls_94, param2:String, param3:_SafeCls_2133)
      {
         super();
         _navigator = param1;
         _SafeStr_6712 = param2;
         _SafeStr_5565 = param3;
         var _loc4_:String = _navigator.getProperty("image.library.url");
         _SafeStr_5520 = _loc4_ + _SafeStr_6712;
         _SafeCls_51.log("[OFFICIAL ROOM ICON IMAGE DOWNLOADER] : " + _SafeStr_5520);
      }
      
      public function startLoad() : void
      {
         var _loc1_:URLRequest = null;
         var _loc2_:AssetLoaderStruct = null;
         if(_navigator.assets.hasAsset(_SafeStr_6712))
         {
            setImage();
         }
         else
         {
            _loc1_ = new URLRequest(_SafeStr_5520);
            _loc2_ = _navigator.assets.loadAssetFromFile(_SafeStr_6712,_loc1_,"image/gif");
            _loc2_.addEventListener("AssetLoaderEventComplete",onImageReady);
            _loc2_.addEventListener("AssetLoaderEventError",onLoadError);
         }
      }
      
      private function onImageReady(param1:AssetLoaderEvent) : void
      {
         if(_disposed)
         {
            return;
         }
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ == null)
         {
            _SafeCls_51.log("Loading pic from url: " + _SafeStr_5520 + " failed. loaderStruct == null");
            return;
         }
         setImage();
      }
      
      private function setImage() : void
      {
         var _loc1_:BitmapData = null;
         if(_navigator && !_navigator.disposed && _SafeStr_5565 && !_SafeStr_5565.disposed)
         {
            _loc1_ = _navigator.getButtonImage(_SafeStr_6712,"");
            if(_loc1_)
            {
               _SafeStr_5565.disposesBitmap = false;
               _SafeStr_5565.bitmap = _loc1_;
               _SafeStr_5565.width = _loc1_.width;
               _SafeStr_5565.height = _loc1_.height;
               _SafeStr_5565.visible = true;
            }
            else
            {
               _SafeCls_51.log("OfficialRoomImageLoader - Image not found: " + _SafeStr_6712);
            }
         }
         dispose();
      }
      
      private function onLoadError(param1:AssetLoaderEvent) : void
      {
         _SafeCls_51.log("Error loading image: " + _SafeStr_5520 + ", " + param1);
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_5565 = null;
         _navigator = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_5520 = "_-57"
 * @identifier _SafeStr_5565 = "_-z1a"
 * @identifier _SafeStr_6712 = "_-N1R"
 */
