package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.habbo.avatar.events.LibraryLoadedEvent;
   import com.sulake.habbo.avatar.structure._SafeCls_2201;
   import com.sulake.habbo.avatar.structure.figure.FigurePart;
   import com.sulake.habbo.avatar.structure.figure.ISetType;
   import com.sulake.habbo.avatar.structure.figure._SafeCls_1839;
   import com.sulake.habbo.utils.HabboWebTools;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AvatarAssetDownloadManager extends EventDispatcherWrapper
   {
      
      public static const LIBRARY_LOADED:String = "LIBRARY_LOADED";
      
      private static const LIB_BODY:String = "hh_human_body";
      
      private static const LIB_ITEMS:String = "hh_human_item";
      
      private static const LIB_AVATAR_EDITOR:String = "hh_avatar_editor";
      
      private var _SafeStr_4571:_SafeCls_582;
      
      private var _libraries:Dictionary;
      
      private var _SafeStr_6809:Dictionary;
      
      private var _assets:_SafeCls_76;
      
      private var _incompleteFigures:Dictionary;
      
      private var _listeners:Dictionary;
      
      private var _SafeStr_4605:AvatarStructure;
      
      private var _SafeStr_9076:String;
      
      private var _SafeStr_6530:String;
      
      private var _SafeStr_8403:Boolean;
      
      private var _SafeStr_7181:int = 3;
      
      private var _SafeStr_5246:AssetLoaderStruct;
      
      private var _downloadShiftTimer:Timer;
      
      private var _SafeStr_5557:Array;
      
      private var _SafeStr_6384:Array;
      
      private var _SafeStr_6175:Array;
      
      private const DOWNLOAD_TIMEOUT:int = 100;
      
      private var _SafeStr_9372:int = 6;
      
      private var _SafeStr_8835:String;
      
      private var _SafeStr_6496:Array;
      
      public function AvatarAssetDownloadManager(param1:_SafeCls_582, param2:_SafeCls_76, param3:String, param4:String, param5:AvatarStructure, param6:String)
      {
         var _loc10_:XmlAsset = null;
         var _loc8_:XML = null;
         _SafeStr_6496 = ["hh_human_body","hh_human_item"];
         super();
         _SafeStr_4571 = param1;
         _libraries = new Dictionary();
         _SafeStr_6809 = new Dictionary();
         _assets = param2;
         _SafeStr_4605 = param5;
         _incompleteFigures = new Dictionary();
         _SafeStr_9076 = param4;
         _SafeStr_6530 = param3;
         _SafeStr_8835 = param6;
         _listeners = new Dictionary();
         _SafeStr_5557 = [];
         _SafeStr_6384 = [];
         _SafeStr_6175 = [];
         if(param4 && param4.indexOf("//rumba.sulake.com") > 0)
         {
            _SafeStr_9372 = 16;
         }
         _SafeStr_4605.renderManager.events.addEventListener("AVATAR_RENDER_READY",purgeInitDownloadBuffer);
         var _loc7_:URLRequest = new URLRequest(param3);
         var _loc9_:_SafeCls_1742 = _assets.getAssetByName("figuremap");
         if(_loc9_ == null)
         {
            _SafeStr_5246 = _assets.loadAssetFromFile("figuremap",_loc7_,"text/xml");
            addMapLoaderEventListeners();
         }
         else
         {
            _loc10_ = _assets.getAssetByName("figuremap") as XmlAsset;
            _loc8_ = (_loc10_.content as XML).copy();
            loadFigureMapData(_loc8_);
         }
         _downloadShiftTimer = new Timer(100,1);
         _downloadShiftTimer.addEventListener("timerComplete",onNextDownloadTimeout);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_6809 = null;
         _assets = null;
         _incompleteFigures = null;
         _listeners = null;
         if(_SafeStr_4605.renderManager)
         {
            _SafeStr_4605.renderManager.events.removeEventListener("AVATAR_RENDER_READY",purgeInitDownloadBuffer);
         }
         _SafeStr_4605 = null;
         _SafeStr_6384 = null;
         _SafeStr_5557 = null;
         if(_downloadShiftTimer)
         {
            _downloadShiftTimer.stop();
            _downloadShiftTimer = null;
         }
         if(_SafeStr_5246)
         {
            removeMapLoaderEventListeners();
            _SafeStr_5246 = null;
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
            HabboWebTools.logEventLog("Figuremap download error " + _SafeStr_6530);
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
            _SafeStr_5246 = _assets.loadAssetFromFile("figuremap",_loc3_,"text/xml");
            addMapLoaderEventListeners();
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
         loadFigureMapData(_loc2_);
      }
      
      private function loadFigureMapData(param1:XML) : void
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
      
      public function loadMandatoryLibs() : void
      {
         var _loc2_:AvatarAssetDownloadLibrary = null;
         var _loc1_:Array = _SafeStr_6496.slice();
         for each(var _loc3_ in _loc1_)
         {
            _loc2_ = _libraries[_loc3_];
            if(_loc2_)
            {
               _loc2_.isMandatory = true;
               addToQueue(_loc2_);
            }
            else
            {
               _SafeCls_51.log("Missing mandatory library: " + _loc3_);
            }
         }
         _downloadShiftTimer.start();
      }
      
      private function purgeInitDownloadBuffer(param1:Event) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in _SafeStr_5557)
         {
            loadFigureSetData(_loc2_[0],_loc2_[1]);
         }
         _SafeStr_5557 = [];
      }
      
      private function generateMap(param1:XML) : void
      {
         var _loc2_:AvatarAssetDownloadLibrary = null;
         var _loc3_:String = null;
         var _loc6_:Array = null;
         for each(var _loc5_ in param1.lib)
         {
            _loc2_ = new AvatarAssetDownloadLibrary(_loc5_.@id,_loc5_.@revision,_SafeStr_9076,_assets,_SafeStr_8835);
            _loc2_.addEventListener("complete",libraryComplete);
            _libraries[_loc2_.libraryName] = _loc2_;
            for each(var _loc4_ in _loc5_.part)
            {
               _loc3_ = _loc4_.@type + ":" + _loc4_.@id;
               _loc6_ = _SafeStr_6809[_loc3_];
               if(_loc6_ == null)
               {
                  _loc6_ = [];
               }
               _loc6_.push(_loc2_);
               _SafeStr_6809[_loc3_] = _loc6_;
            }
         }
      }
      
      public function isReady(param1:_SafeCls_1987) : Boolean
      {
         if(!_SafeStr_8403 || !_SafeStr_4605.renderManager.isReady)
         {
            return false;
         }
         var _loc2_:Array = getLibsToDownload(param1);
         return _loc2_.length == 0;
      }
      
      public function loadFigureSetData(param1:_SafeCls_1987, param2:_SafeCls_67) : void
      {
         var _loc5_:Array = null;
         if(!_SafeStr_8403 || !_SafeStr_4605.renderManager.isReady)
         {
            _SafeStr_5557.push([param1,param2]);
            return;
         }
         var _loc6_:String = param1.getFigureString();
         var _loc4_:Array = getLibsToDownload(param1);
         if(_loc4_.length > 0)
         {
            if(param2 && !param2.disposed)
            {
               _loc5_ = _listeners[_loc6_];
               if(_loc5_ == null)
               {
                  _loc5_ = [];
               }
               _loc5_.push(param2);
               _listeners[_loc6_] = _loc5_;
            }
            _incompleteFigures[_loc6_] = _loc4_;
            for each(var _loc3_ in _loc4_)
            {
               addToQueue(_loc3_);
            }
            _downloadShiftTimer.start();
         }
         else if(param2 != null && !param2.disposed)
         {
            param2.avatarImageReady(_loc6_);
         }
      }
      
      private function libraryComplete(param1:Event) : void
      {
         var _loc10_:String = null;
         var _loc4_:Array = null;
         var _loc12_:Boolean = false;
         var _loc5_:Array = null;
         var _loc8_:AvatarAssetDownloadLibrary = null;
         var _loc9_:int = 0;
         if(disposed)
         {
            return;
         }
         var _loc11_:Array = [];
         for(_loc10_ in _incompleteFigures)
         {
            _loc12_ = true;
            _loc4_ = _incompleteFigures[_loc10_];
            for each(var _loc3_ in _loc4_)
            {
               if(!_loc3_.isReady)
               {
                  _loc12_ = false;
                  break;
               }
            }
            if(_loc12_)
            {
               _loc11_.push(_loc10_);
               _loc5_ = _listeners[_loc10_];
               for each(var _loc7_ in _loc5_)
               {
                  if(_loc7_ != null && !_loc7_.disposed)
                  {
                     _loc7_.avatarImageReady(_loc10_);
                  }
               }
               delete _listeners[_loc10_];
            }
         }
         for each(_loc10_ in _loc11_)
         {
            delete _incompleteFigures[_loc10_];
         }
         var _loc6_:String = (param1.target as AvatarAssetDownloadLibrary).libraryName;
         var _loc2_:int = _SafeStr_6496.indexOf(_loc6_);
         if(_loc2_ != -1)
         {
            _SafeStr_6496.splice(_loc2_,1);
            if(_SafeStr_6496.length == 0)
            {
               _SafeStr_4571.onMandatoryLibrariesReady();
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _SafeStr_6175.length)
         {
            _loc8_ = _SafeStr_6175[_loc9_];
            if(_loc8_.libraryName == _loc6_)
            {
               _SafeStr_6175.splice(_loc9_,1);
            }
            _loc9_++;
         }
         if(_loc11_.length > 0)
         {
            dispatchEvent(new LibraryLoadedEvent("LIBRARY_LOADED",_loc6_));
         }
         _downloadShiftTimer.start();
      }
      
      public function isMissingMandatoryLibs() : Boolean
      {
         return _SafeStr_6496.length > 0;
      }
      
      private function getLibsToDownload(param1:_SafeCls_1987) : Array
      {
         var _loc12_:ISetType = null;
         var _loc7_:int = 0;
         var _loc5_:_SafeCls_1839 = null;
         var _loc11_:String = null;
         var _loc4_:Array = null;
         var _loc8_:Array = [];
         if(!_SafeStr_4605)
         {
            return _loc8_;
         }
         if(!param1)
         {
            return _loc8_;
         }
         var _loc2_:_SafeCls_2201 = _SafeStr_4605.figureData;
         if(!_loc2_)
         {
            return _loc8_;
         }
         var _loc10_:Array = param1.getPartTypeIds();
         for each(var _loc6_ in _loc10_)
         {
            _loc12_ = _loc2_.getSetType(_loc6_);
            if(_loc12_)
            {
               _loc7_ = param1.getPartSetId(_loc6_);
               _loc5_ = _loc12_.getPartSet(_loc7_);
               if(_loc5_)
               {
                  for each(var _loc9_ in _loc5_.parts)
                  {
                     _loc11_ = _loc9_.type + ":" + _loc9_.id;
                     _loc4_ = _SafeStr_6809[_loc11_];
                     if(_loc4_ != null)
                     {
                        for each(var _loc3_ in _loc4_)
                        {
                           if(_loc3_ != null)
                           {
                              if(!_loc3_.isReady)
                              {
                                 if(_loc8_.indexOf(_loc3_) == -1)
                                 {
                                    _loc8_.push(_loc3_);
                                 }
                              }
                           }
                        }
                     }
                  }
               }
            }
         }
         return _loc8_;
      }
      
      private function processPending() : void
      {
         var _loc1_:AvatarAssetDownloadLibrary = null;
         while(_SafeStr_6384.length > 0 && _SafeStr_6175.length < _SafeStr_9372)
         {
            _loc1_ = _SafeStr_6384.shift();
            _SafeStr_6175.push(_loc1_);
            _loc1_.startDownloading();
         }
      }
      
      private function addToQueue(param1:AvatarAssetDownloadLibrary) : void
      {
         if(!param1.isReady && _SafeStr_6384.indexOf(param1) == -1 && _SafeStr_6175.indexOf(param1) == -1)
         {
            _SafeStr_6384.push(param1);
         }
      }
      
      private function onNextDownloadTimeout(param1:Event = null) : void
      {
         processPending();
      }
      
      public function purge() : void
      {
         for each(var _loc1_ in _libraries)
         {
            if(_loc1_.isReady && !_loc1_.isMandatory)
            {
               _loc1_.purge();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_582 = "_-cp"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1839 = "_-Y2Y"
 * @identifier _SafeCls_1987 = "_-OK"
 * @identifier _SafeCls_2201 = "_-y1I"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4605 = "_-7h"
 * @identifier _SafeStr_5246 = "_-M1U"
 * @identifier _SafeStr_5557 = "_-O1W"
 * @identifier _SafeStr_6175 = "_-51Z"
 * @identifier _SafeStr_6384 = "_-e1L"
 * @identifier _SafeStr_6496 = "_-y1H"
 * @identifier _SafeStr_6530 = "_-A2y"
 * @identifier _SafeStr_6809 = "_-621"
 * @identifier _SafeStr_7181 = "_-A2P"
 * @identifier _SafeStr_8403 = "_-n1W"
 * @identifier _SafeStr_8835 = "_-01s"
 * @identifier _SafeStr_9076 = "_-R4"
 * @identifier _SafeStr_9372 = "_-W1"
 */
