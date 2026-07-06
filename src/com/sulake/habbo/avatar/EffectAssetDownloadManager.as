package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.habbo.avatar.events.LibraryLoadedEvent;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class EffectAssetDownloadManager extends EventDispatcherWrapper
   {
      
      public static const LIBRARY_LOADED:String = "LIBRARY_LOADED";
      
      private var _SafeStr_6496:Array;
      
      private var _SafeStr_6481:Dictionary;
      
      private var _SafeStr_7181:int = 3;
      
      private var _SafeStr_5246:AssetLoaderStruct;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_8403:Boolean;
      
      private var _SafeStr_6530:String;
      
      private var _SafeStr_9076:String;
      
      private var _SafeStr_8835:String;
      
      private var _SafeStr_4605:AvatarStructure;
      
      private var _listeners:Dictionary;
      
      private var _SafeStr_7047:Dictionary;
      
      private var _downloadShiftTimer:Timer;
      
      private var _SafeStr_5557:Array;
      
      private var _SafeStr_6384:Array;
      
      private var _SafeStr_6175:Array;
      
      private const DOWNLOAD_TIMEOUT:int = 100;
      
      private const MAX_SIMULTANEOUS_DOWNLOADS:int = 2;
      
      public function EffectAssetDownloadManager(param1:_SafeCls_76, param2:String, param3:String, param4:AvatarStructure, param5:String)
      {
         var _loc9_:XmlAsset = null;
         var _loc7_:XML = null;
         _SafeStr_6496 = ["dance.1","dance.2","dance.3","dance.4"];
         super();
         _SafeStr_6481 = new Dictionary();
         _assets = param1;
         _SafeStr_4605 = param4;
         _SafeStr_6530 = param2;
         _SafeStr_9076 = param3;
         _SafeStr_8835 = param5;
         _listeners = new Dictionary();
         _SafeStr_7047 = new Dictionary();
         _SafeStr_5557 = [];
         _SafeStr_6384 = [];
         _SafeStr_6175 = [];
         var _loc6_:URLRequest = new URLRequest(_SafeStr_6530);
         var _loc8_:_SafeCls_1742 = _assets.getAssetByName("effectmap");
         if(_loc8_ == null)
         {
            _SafeStr_5246 = _assets.loadAssetFromFile("effectmap",_loc6_,"text/xml");
            addMapLoaderEventListeners();
         }
         else
         {
            _loc9_ = _assets.getAssetByName("effectmap") as XmlAsset;
            _loc7_ = (_loc9_.content as XML).copy();
            loadEffectMapData(_loc7_);
         }
         _downloadShiftTimer = new Timer(100,1);
         _downloadShiftTimer.addEventListener("timerComplete",onNextDownloadTimeout);
         _SafeStr_4605.renderManager.events.addEventListener("AVATAR_RENDER_READY",purgeInitDownloadBuffer);
      }
      
      public function loadMandatoryLibs() : void
      {
         var _loc4_:Array = null;
         var _loc1_:Array = _SafeStr_6496.slice();
         for each(var _loc3_ in _loc1_)
         {
            _loc4_ = _SafeStr_6481[_loc3_];
            if(_loc4_ != null)
            {
               for each(var _loc2_ in _loc4_)
               {
                  addToQueue(_loc2_);
               }
            }
         }
      }
      
      private function addMapLoaderEventListeners() : void
      {
         if(_SafeStr_5246)
         {
            _SafeStr_5246.addEventListener("AssetLoaderEventComplete",onConfigurationComplete);
            _SafeStr_5246.addEventListener("AssetLoaderEventError",onConfigurationError);
         }
      }
      
      private function removeMapLoaderEventListeners() : void
      {
         if(_SafeStr_5246)
         {
            _SafeStr_5246.removeEventListener("AssetLoaderEventComplete",onConfigurationComplete);
            _SafeStr_5246.removeEventListener("AssetLoaderEventError",onConfigurationError);
         }
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         var _loc2_:XML = null;
         if(disposed)
         {
            return;
         }
         var _loc3_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc3_ == null)
         {
            return;
         }
         try
         {
            _loc2_ = new XML(_loc3_.assetLoader.content as String);
         }
         catch(e:Error)
         {
            return;
         }
         loadEffectMapData(_loc2_);
      }
      
      private function onConfigurationError(param1:Event) : void
      {
         var _loc2_:String = null;
         var _loc3_:URLRequest = null;
         if(disposed)
         {
            return;
         }
         _SafeStr_7181 = _SafeStr_7181 - 1;
         if(_SafeStr_7181 <= 0)
         {
            HabboWebTools.logEventLog("Effect download error " + _SafeStr_6530);
         }
         else
         {
            if(_SafeStr_6530.indexOf("?") > 0)
            {
               _loc2_ = _SafeStr_6530 + "&retry=" + _SafeStr_7181;
            }
            else
            {
               _loc2_ = _SafeStr_6530 + "?retry=" + _SafeStr_7181;
            }
            removeMapLoaderEventListeners();
            _loc3_ = new URLRequest(_loc2_);
            _SafeStr_5246 = _assets.loadAssetFromFile("effectmap",_loc3_,"text/xml");
            addMapLoaderEventListeners();
         }
      }
      
      private function loadEffectMapData(param1:XML) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.toString() == "")
         {
            return;
         }
         generateMap(param1);
         loadMandatoryLibs();
         _SafeStr_8403 = true;
         dispatchEvent(new Event("complete"));
      }
      
      private function generateMap(param1:XML) : void
      {
         var _loc2_:EffectAssetDownloadLibrary = null;
         var _loc3_:String = null;
         var _loc5_:Array = null;
         for each(var _loc4_ in param1.effect)
         {
            _loc2_ = new EffectAssetDownloadLibrary(_loc4_.@lib,"0",_SafeStr_9076,_assets,_SafeStr_8835);
            _loc2_.addEventListener("complete",libraryComplete);
            _loc3_ = _loc4_.@id;
            _loc5_ = _SafeStr_6481[_loc3_];
            if(_loc5_ == null)
            {
               _loc5_ = [];
            }
            _loc5_.push(_loc2_);
            _SafeStr_6481[_loc3_] = _loc5_;
         }
      }
      
      private function libraryComplete(param1:Event) : void
      {
         var _loc2_:String = null;
         var _loc11_:Array = null;
         var _loc10_:Boolean = false;
         var _loc5_:Array = null;
         var _loc7_:EffectAssetDownloadLibrary = null;
         var _loc8_:int = 0;
         if(disposed)
         {
            return;
         }
         var _loc4_:Array = [];
         var _loc9_:EffectAssetDownloadLibrary = param1.target as EffectAssetDownloadLibrary;
         _SafeStr_4605.registerAnimation(_loc9_.animation);
         for(_loc2_ in _SafeStr_7047)
         {
            _loc10_ = true;
            _loc11_ = _SafeStr_7047[_loc2_];
            for each(var _loc3_ in _loc11_)
            {
               if(!_loc3_.isReady)
               {
                  _loc10_ = false;
                  break;
               }
            }
            if(_loc10_)
            {
               _loc4_.push(_loc2_);
               _loc5_ = _listeners[_loc2_];
               for each(var _loc6_ in _loc5_)
               {
                  if(_loc6_ != null && !_loc6_.disposed)
                  {
                     _loc6_.avatarEffectReady(parseInt(_loc2_));
                  }
               }
               delete _listeners[_loc2_];
            }
         }
         for each(_loc2_ in _loc4_)
         {
            delete _SafeStr_7047[_loc2_];
         }
         while(_loc8_ < _SafeStr_6175.length)
         {
            _loc7_ = _SafeStr_6175[_loc8_];
            if(_loc7_.name == _loc9_.name)
            {
               _SafeStr_6175.splice(_loc8_,1);
            }
            _loc8_++;
         }
         if(_loc4_.length > 0)
         {
            dispatchEvent(new LibraryLoadedEvent("LIBRARY_LOADED",_loc9_.name));
         }
         _downloadShiftTimer.start();
      }
      
      public function isReady(param1:int) : Boolean
      {
         if(!_SafeStr_8403 || !_SafeStr_4605.renderManager.isReady)
         {
            return false;
         }
         var _loc2_:Array = getLibsToDownload(param1);
         return _loc2_.length == 0;
      }
      
      public function loadEffectData(param1:int, param2:_SafeCls_1792) : void
      {
         var _loc5_:Array = null;
         if(!_SafeStr_8403 || !_SafeStr_4605.renderManager.isReady)
         {
            _SafeStr_5557.push([param1,param2]);
            return;
         }
         var _loc4_:Array = getLibsToDownload(param1);
         if(_loc4_.length > 0)
         {
            if(param2 && !param2.disposed)
            {
               _loc5_ = _listeners[String(param1)];
               if(_loc5_ == null)
               {
                  _loc5_ = [];
               }
               _loc5_.push(param2);
               _listeners[String(param1)] = _loc5_;
            }
            _SafeStr_7047[String(param1)] = _loc4_;
            for each(var _loc3_ in _loc4_)
            {
               addToQueue(_loc3_);
            }
         }
         else if(param2 != null && !param2.disposed)
         {
            param2.avatarEffectReady(param1);
            _SafeCls_51.log("Effect ready to use: " + param1);
         }
      }
      
      private function getLibsToDownload(param1:int) : Array
      {
         var _loc3_:Array = [];
         if(!_SafeStr_4605)
         {
            return _loc3_;
         }
         var _loc4_:Array = _SafeStr_6481[String(param1)];
         if(_loc4_ != null)
         {
            for each(var _loc2_ in _loc4_)
            {
               if(_loc2_ != null)
               {
                  if(!_loc2_.isReady)
                  {
                     if(_loc3_.indexOf(_loc2_) == -1)
                     {
                        _loc3_.push(_loc2_);
                     }
                  }
               }
            }
         }
         return _loc3_;
      }
      
      private function processPending() : void
      {
         var _loc1_:EffectAssetDownloadLibrary = null;
         while(_SafeStr_6384.length > 0 && _SafeStr_6175.length < 2)
         {
            _loc1_ = _SafeStr_6384.shift();
            _loc1_.startDownloading();
            _SafeStr_6175.push(_loc1_);
         }
      }
      
      private function addToQueue(param1:EffectAssetDownloadLibrary) : void
      {
         if(!param1.isReady && _SafeStr_6384.indexOf(param1) == -1 && _SafeStr_6175.indexOf(param1) == -1)
         {
            _SafeStr_6384.push(param1);
            processPending();
         }
      }
      
      private function onNextDownloadTimeout(param1:Event = null) : void
      {
         processPending();
      }
      
      private function purgeInitDownloadBuffer(param1:Event) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_5557)
         {
            loadEffectData(_loc2_[0],_loc2_[1]);
         }
         _SafeStr_5557 = [];
      }
      
      public function get map() : Dictionary
      {
         return _SafeStr_6481;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1792 = "_-o1w"
 * @identifier _SafeStr_4605 = "_-7h"
 * @identifier _SafeStr_5246 = "_-M1U"
 * @identifier _SafeStr_5557 = "_-O1W"
 * @identifier _SafeStr_6175 = "_-51Z"
 * @identifier _SafeStr_6384 = "_-e1L"
 * @identifier _SafeStr_6481 = "_-mM"
 * @identifier _SafeStr_6496 = "_-y1H"
 * @identifier _SafeStr_6530 = "_-A2y"
 * @identifier _SafeStr_7047 = "_-H2O"
 * @identifier _SafeStr_7181 = "_-A2P"
 * @identifier _SafeStr_8403 = "_-n1W"
 * @identifier _SafeStr_8835 = "_-01s"
 * @identifier _SafeStr_9076 = "_-R4"
 */
