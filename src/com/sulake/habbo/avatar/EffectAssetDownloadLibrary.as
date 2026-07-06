package com.sulake.habbo.avatar
{
   import _SafePkg_1992._SafeCls_1991;
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils._SafeCls_78;
   import com.sulake.core.utils._SafeCls_91;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.ByteArray;
   
   public class EffectAssetDownloadLibrary extends EventDispatcherWrapper implements _SafeCls_1991
   {
      
      private static var STATE_IDLE:int = 0;
      
      private static var STATE_DOWNLOADING:int = 1;
      
      private static var STATE_READY:int = 2;
      
      private var _SafeStr_4597:int;
      
      private var _name:String;
      
      private var _SafeStr_9050:String;
      
      private var _downloadUrl:String;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_6725:XML;
      
      public function EffectAssetDownloadLibrary(param1:String, param2:String, param3:String, param4:_SafeCls_76, param5:String)
      {
         super();
         _SafeStr_4597 = STATE_IDLE;
         _assets = param4;
         _name = param1;
         _SafeStr_9050 = param2;
         _downloadUrl = param3 + param5;
         _downloadUrl = _downloadUrl.replace("%libname%",_name);
         _downloadUrl = _downloadUrl.replace("%revision%",_SafeStr_9050);
         var _loc6_:AssetLibraryCollection = _assets as AssetLibraryCollection;
         var _loc7_:_SafeCls_76 = _loc6_.getAssetLibraryByUrl(_name + ".swf");
         if(_loc7_ != null)
         {
            _SafeStr_4597 = STATE_READY;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function startDownloading() : void
      {
         _SafeStr_4597 = STATE_DOWNLOADING;
         var _loc1_:URLRequest = new URLRequest(_downloadUrl);
         var _loc2_:_SafeCls_91 = new _SafeCls_91();
         _assets.loadFromFile(_loc2_,true);
         _loc2_.addEventListener("LIBRARY_LOADER_EVENT_COMPLETE",onLoaderComplete);
         _loc2_.addEventListener("LIBRARY_LOADER_EVENT_ERROR",onLoaderError);
         _loc2_.load(_loc1_);
      }
      
      private function onLoaderError(param1:_SafeCls_78) : void
      {
         _SafeCls_48.error("Could not load effect asset library " + _name + " from URL " + _downloadUrl + " HTTP status " + param1.status + " bytes loaded " + param1.bytesLoaded + "/" + param1.bytesTotal,false,2);
      }
      
      private function onLoaderComplete(param1:Event) : void
      {
         var _loc5_:ByteArray = null;
         var _loc3_:ByteArray = null;
         var _loc2_:_SafeCls_91 = param1.target as _SafeCls_91;
         _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_COMPLETE",onLoaderComplete);
         _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_ERROR",onLoaderError);
         var _loc4_:Object = (_loc2_.resource as Object).animation;
         if(_loc4_ is XML)
         {
            _SafeStr_6725 = _loc4_ as XML;
         }
         else if(_loc4_ is Class)
         {
            _loc5_ = new (_loc4_ as Class)() as ByteArray;
            _SafeStr_6725 = new XML(_loc5_.readUTFBytes(_loc5_.length));
         }
         else if(_loc4_ is ByteArray)
         {
            _loc3_ = _loc4_ as ByteArray;
            _SafeStr_6725 = new XML(_loc3_.readUTFBytes(_loc3_.length));
         }
         _SafeStr_4597 = STATE_READY;
         dispatchEvent(new Event("complete"));
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_4597 == STATE_READY;
      }
      
      public function toString() : String
      {
         var _loc1_:String = _name;
         return _loc1_ + (isReady ? "[x]" : "[ ]");
      }
      
      public function get animation() : XML
      {
         return _SafeStr_6725;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_78 = "_-kK"
 * @identifier _SafeCls_91 = "_-x16"
 * @identifier _SafeCls_1991 = "_-5n"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_6725 = "_-T2m"
 * @identifier _SafeStr_9050 = "_-z1t"
 */
