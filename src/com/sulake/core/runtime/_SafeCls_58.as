package com.sulake.core.runtime
{
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.runtime.events.LibraryProgressEvent;
   import com.sulake.core.utils.LibraryLoaderQueue;
   import com.sulake.core.utils._SafeCls_53;
   import com.sulake.core.utils._SafeCls_78;
   import com.sulake.core.utils._SafeCls_309;
   import com.sulake.core.utils._SafeCls_91;
   import com.sulake.core.utils.profiler.ProfilerViewer;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.events.IEventDispatcher;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.getQualifiedClassName;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public final class _SafeCls_58 extends _SafeCls_56 implements _SafeCls_57
   {
      
      private static const NUM_UPDATE_RECEIVER_LEVELS:uint = 3;
      
      private static const CONFIG_XML_NODE_ASSET_LIBRARIES:String = "asset-libraries";
      
      private static const CONFIG_XML_NODE_ASSET_LIBRARY:String = "library";
      
      private static const CONFIG_XML_NODE_SERVICE_LIBRARIES:String = "service-libraries";
      
      private static const CONFIG_XML_NODE_SERVICE_LIBRARY:String = "library";
      
      private static const CONFIG_XML_NODE_COMPONENT_LIBRARIES:String = "component-libraries";
      
      private static const CONFIG_XML_NODE_COMPONENT_LIBRARY:String = "library";
      
      private static var _SafeStr_8960:_SafeCls_53;
      
      private var _SafeStr_5312:LibraryLoaderQueue;
      
      private var _loadingEventDelegate:IEventDispatcher;
      
      private var _numberOfFilesInConfig:uint;
      
      private var _SafeStr_4787:Function;
      
      private var _SafeStr_5071:Profiler;
      
      private var _SafeStr_8150:_SafeCls_46;
      
      private var _SafeStr_5193:Array;
      
      private var _SafeStr_5998:Array;
      
      private var _lastUpdateTimeMs:uint;
      
      private var _SafeStr_7020:uint = 0;
      
      private var _hibernationLevel:int = -1;
      
      private var _hibernationUpdateFrequency:uint;
      
      private var _SafeStr_4998:Dictionary;
      
      private var _rebootOnNextFrame:Boolean;
      
      public function _SafeCls_58(param1:DisplayObjectContainer, param2:_SafeCls_46, param3:uint, param4:Dictionary)
      {
         var _loc5_:* = 0;
         super(this,2,new AssetLibraryCollection("_core_assets"));
         if(param4 == null)
         {
            param4 = new Dictionary();
         }
         _SafeStr_4998 = param4;
         _SafeStr_7020 = param3;
         _SafeStr_6205 = (param3 & 0x0F) == 15;
         _SafeStr_5193 = [];
         _SafeStr_5998 = [];
         _SafeStr_5314 = param1;
         _SafeStr_8150 = param2;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _SafeStr_5193.push([]);
            _SafeStr_5998.push(0);
            _loc5_++;
         }
         _lastUpdateTimeMs = getTimer();
         attachComponent(this,[new IIDCore()]);
         _SafeStr_5314.addEventListener("enterFrame",onEnterFrame);
         switch(param3 & 0x0F)
         {
            case 0:
               debug("Core; using simple frame update handler");
               _SafeStr_4787 = simpleFrameUpdateHandler;
               break;
            case 1:
               debug("Core; using complex frame update handler");
               _SafeStr_4787 = complexFrameUpdateHandler;
               break;
            case 2:
               debug("Core; using profiler frame update handler");
               _SafeStr_4787 = profilerFrameUpdateHandler;
               _SafeStr_5071 = new Profiler(this);
               attachComponent(_SafeStr_5071,[new IIDProfiler()]);
               _SafeStr_5314.addChild(new ProfilerViewer(_SafeStr_5071));
               break;
            case 4:
               debug("Core; using experimental frame update handler");
               _SafeStr_4787 = experimentalFrameUpdateHandler;
               break;
            case 15:
               debug("Core; using debug frame update handler");
               _SafeStr_4787 = debugFrameUpdateHandler;
         }
      }
      
      private static function writeObjectToProxy(param1:String, param2:Object) : Boolean
      {
         var _loc3_:_SafeCls_53 = null;
         var _loc4_:ByteArray = null;
         try
         {
            _loc3_ = _SafeCls_48.instance.fileProxy;
            if(_loc3_)
            {
               _loc4_ = new ByteArray();
               _loc4_.writeObject(param2);
               _loc3_.writeCache(param1,_loc4_);
               return true;
            }
            return false;
         }
         catch(e:Error)
         {
            _SafeCls_51.log("Caught error when writing Object (" + param1 + ") to IFileProxy: " + e.toString());
         }
         return false;
      }
      
      private static function readObjectFromProxy(param1:String) : Object
      {
         var _loc2_:_SafeCls_53 = null;
         var _loc3_:ByteArray = null;
         try
         {
            _loc2_ = _SafeCls_48.instance.fileProxy;
            if(_loc2_)
            {
               _loc3_ = _loc2_.readCache(param1);
               if(_loc3_)
               {
                  return _loc3_.readObject();
               }
            }
            return null;
         }
         catch(e:Error)
         {
            _SafeCls_51.log("Caught error when reading Object (" + param1 + ") from IFileProxy: " + e.toString());
         }
         return null;
      }
      
      public function set fileProxy(param1:_SafeCls_53) : void
      {
         _SafeStr_8960 = param1;
      }
      
      public function get fileProxy() : _SafeCls_53
      {
         return _SafeStr_8960;
      }
      
      public function getNumberOfFilesPending() : uint
      {
         return _SafeStr_5312.length;
      }
      
      public function getNumberOfFilesLoaded() : uint
      {
         return _numberOfFilesInConfig - getNumberOfFilesPending();
      }
      
      public function get arguments() : Dictionary
      {
         return _SafeStr_4998;
      }
      
      public function clearArguments() : void
      {
         _SafeStr_4998 = new Dictionary();
      }
      
      public function initialize() : void
      {
         if(hasLockedComponents())
         {
            events.addEventListener("COMPONENT_EVENT_UNLOCKED",unlockEventHandler);
         }
         else
         {
            doInitialize();
         }
      }
      
      private function unlockEventHandler(param1:Event) : void
      {
         if(!hasLockedComponents())
         {
            events.removeEventListener("COMPONENT_EVENT_UNLOCKED",unlockEventHandler);
            doInitialize();
         }
      }
      
      private function doInitialize() : void
      {
         events.dispatchEvent(new Event("COMPONENT_EVENT_RUNNING"));
         _SafeCls_309.start();
      }
      
      public function hasLockedComponents() : Boolean
      {
         if(_SafeStr_4814 != null)
         {
            for each(var _loc1_ in _SafeStr_4814)
            {
               if(_loc1_.locked)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function getLockedComponents() : Array
      {
         var _loc2_:Array = [];
         if(_SafeStr_4814 != null)
         {
            for each(var _loc1_ in _SafeStr_4814)
            {
               if(_loc1_.locked)
               {
                  _loc2_.push(_loc1_);
               }
            }
         }
         return _loc2_;
      }
      
      override public function dispose() : void
      {
         var _loc2_:Array = null;
         var _loc1_:* = undefined;
         var _loc3_:* = 0;
         var _loc4_:* = 0;
         if(!disposed)
         {
            debug("Disposing core");
            _SafeCls_309.stop();
            try
            {
               _loc4_ = 0;
               while(_loc4_ < 3)
               {
                  _loc2_ = _SafeStr_5193[_loc4_] as Array;
                  _loc3_ = _loc2_.length;
                  while(_loc3_-- > 0)
                  {
                     _loc1_ = _loc2_.pop();
                     if(_loc1_ is UpdateDelegate)
                     {
                        UpdateDelegate(_loc1_).dispose();
                     }
                  }
                  _loc4_++;
               }
            }
            catch(e:Error)
            {
            }
            if(_SafeStr_5314)
            {
               _SafeStr_5314.removeEventListener("enterFrame",onEnterFrame);
               _SafeStr_5314 = null;
            }
            if(_SafeStr_5312 != null)
            {
               _SafeStr_5312.dispose();
               _SafeStr_5312 = null;
            }
            super.dispose();
         }
      }
      
      override public function error(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : Boolean
      {
         super.error(param1,param2,param3,param4);
         _SafeStr_8150.logError(param1,param2,param3,param4);
         if(param2 && isCrashOnCriticalError && !isExcludedFromCrash(param3))
         {
            dispose();
            return true;
         }
         return false;
      }
      
      private function get isCrashOnCriticalError() : Boolean
      {
         return getBoolean("error_handling.crash_on_critical_error");
      }
      
      private function isExcludedFromCrash(param1:int) : Boolean
      {
         var _loc2_:String = getProperty("error_handling.exclude_crashing");
         if(!_loc2_)
         {
            return false;
         }
         var _loc3_:Array = _loc2_.split(",");
         return _loc3_.indexOf(param1.toString()) != -1;
      }
      
      public function readConfigDocument(param1:XML, param2:IEventDispatcher = null) : void
      {
         var _loc3_:XML = null;
         var _loc7_:XMLList = null;
         var _loc4_:* = null;
         var _loc8_:String = null;
         var _loc5_:_SafeCls_91 = null;
         var _loc6_:LoaderContext = new LoaderContext(false,ApplicationDomain.currentDomain,null);
         debug("Parsing config document");
         _loadingEventDelegate = param2;
         if(_SafeStr_5312 == null)
         {
            _SafeStr_5312 = new LibraryLoaderQueue(_SafeStr_6205);
         }
         _loc3_ = param1.child("asset-libraries")[0];
         if(_loc3_ != null)
         {
            _loc7_ = _loc3_.child("library");
            for each(_loc4_ in _loc7_)
            {
               _loc8_ = _loc4_.attribute("url").toString();
               _loc5_ = new _SafeCls_91(_loc6_,true,_SafeStr_6205);
               assets.loadFromFile(_loc5_,true);
               _loc5_.load(new URLRequest(_loc8_));
               _SafeStr_5312.push(_loc5_);
               _loc5_.addEventListener("LIBRARY_LOADER_EVENT_COMPLETE",updateLoadingProcess);
               _loc5_.addEventListener("LIBRARY_LOADER_EVENT_ERROR",errorInLoadingProcess);
               _numberOfFilesInConfig = _numberOfFilesInConfig + 1;
            }
         }
         _loc3_ = param1.child("service-libraries")[0];
         if(_loc3_ != null)
         {
            _loc7_ = _loc3_.child("library");
            for each(_loc4_ in _loc7_)
            {
               _loc8_ = _loc4_.attribute("url").toString();
               _loc5_ = new _SafeCls_91(_loc6_,true,_SafeStr_6205);
               _loc5_.load(new URLRequest(_loc8_));
               _SafeStr_5312.push(_loc5_);
               _loc5_.addEventListener("LIBRARY_LOADER_EVENT_COMPLETE",updateLoadingProcess);
               _loc5_.addEventListener("LIBRARY_LOADER_EVENT_ERROR",errorInLoadingProcess);
               _numberOfFilesInConfig = _numberOfFilesInConfig + 1;
            }
         }
         _loc3_ = param1.child("component-libraries")[0];
         if(_loc3_ != null)
         {
            _loc7_ = _loc3_.child("library");
            for each(_loc4_ in _loc7_)
            {
               _loc8_ = _loc4_.attribute("url").toString();
               _loc5_ = new _SafeCls_91(_loc6_,true,_SafeStr_6205);
               _loc5_.load(new URLRequest(_loc8_));
               _SafeStr_5312.push(_loc5_);
               _loc5_.addEventListener("LIBRARY_LOADER_EVENT_COMPLETE",updateLoadingProcess);
               _loc5_.addEventListener("LIBRARY_LOADER_EVENT_ERROR",errorInLoadingProcess);
               _numberOfFilesInConfig = _numberOfFilesInConfig + 1;
            }
         }
         if(!disposed)
         {
            updateLoadingProcess();
         }
      }
      
      public function writeDictionaryToProxy(param1:String, param2:Dictionary) : Boolean
      {
         return writeObjectToProxy(param1,param2);
      }
      
      public function readDictionaryFromProxy(param1:String) : Dictionary
      {
         return readObjectFromProxy(param1) as Dictionary;
      }
      
      public function writeXMLToProxy(param1:String, param2:XML) : Boolean
      {
         return writeObjectToProxy(param1,param2);
      }
      
      public function readXMLFromProxy(param1:String) : XML
      {
         return readObjectFromProxy(param1) as XML;
      }
      
      public function readStringFromProxy(param1:String) : String
      {
         var _loc2_:_SafeCls_53 = null;
         var _loc3_:ByteArray = null;
         try
         {
            _loc2_ = _SafeCls_48.instance.fileProxy;
            if(_loc2_)
            {
               _loc3_ = _loc2_.readCache(param1);
               if(_loc3_)
               {
                  return _loc3_.readUTFBytes(_loc3_.length);
               }
            }
            return null;
         }
         catch(e:Error)
         {
            _SafeCls_51.log("Caught error when reading Object (" + param1 + ") from IFileProxy: " + e.toString());
         }
         return null;
      }
      
      public function writeStringToProxy(param1:String, param2:String) : Boolean
      {
         var _loc3_:_SafeCls_53 = null;
         var _loc4_:ByteArray = null;
         try
         {
            _loc3_ = _SafeCls_48.instance.fileProxy;
            if(_loc3_)
            {
               _loc4_ = new ByteArray();
               _loc4_.writeUTFBytes(param2);
               _loc3_.writeCache(param1,_loc4_);
               return true;
            }
            return false;
         }
         catch(e:Error)
         {
            _SafeCls_51.log("Caught error when writing String (" + param1 + ") to IFileProxy: " + e.toString());
         }
         return false;
      }
      
      private function errorInLoadingProcess(param1:_SafeCls_78 = null) : void
      {
         var _loc2_:_SafeCls_91 = _SafeCls_91(param1.target);
         error("Failed to download library \"" + _loc2_.url + "\" HTTP status " + param1.status + " bytes loaded " + param1.bytesLoaded + "/" + param1.bytesTotal + " : " + _loc2_.getLastErrorMessage(),true,2);
         if(!disposed)
         {
            updateLoadingProcess(param1);
         }
      }
      
      private function finalizeLoadingEventDelegate() : void
      {
         if(_loadingEventDelegate != null)
         {
            _loadingEventDelegate.dispatchEvent(new Event("complete"));
            _loadingEventDelegate = null;
         }
      }
      
      private function updateLoadingProgress(param1:_SafeCls_78 = null) : void
      {
         var _loc2_:_SafeCls_91 = null;
         if(_loadingEventDelegate != null)
         {
            _loc2_ = param1.target as _SafeCls_91;
            _loadingEventDelegate.dispatchEvent(new LibraryProgressEvent(_loc2_.url,param1.bytesLoaded,param1.bytesTotal,_loc2_.elapsedTime));
         }
      }
      
      private function updateLoadingProcess(param1:_SafeCls_78 = null) : void
      {
         var _loc2_:_SafeCls_91 = null;
         var _loc3_:String = null;
         if(param1 != null)
         {
            if(param1.type == "LIBRARY_LOADER_EVENT_COMPLETE" || param1.type == "LIBRARY_LOADER_EVENT_ERROR")
            {
               _loc2_ = param1.target as _SafeCls_91;
               _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_COMPLETE",updateLoadingProcess);
               _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_ERROR",errorInLoadingProcess);
               _loc2_.removeEventListener("LIBRARY_LOADER_EVENT_PROGRESS",updateLoadingProgress);
               _loc3_ = _loc2_.url;
               debug("Loading library \"" + _loc3_ + "\" " + (param1.type == "LIBRARY_LOADER_EVENT_COMPLETE" ? "ready" : "failed\n" + _loc2_.getLastErrorMessage()));
               _loc2_.dispose();
               if(!disposed)
               {
                  if(_loadingEventDelegate != null)
                  {
                     _loadingEventDelegate.dispatchEvent(new LibraryProgressEvent(_loc2_.url,_numberOfFilesInConfig - _SafeStr_5312.length,_numberOfFilesInConfig,_loc2_.elapsedTime));
                  }
               }
            }
         }
         if(!disposed)
         {
            if(_SafeStr_5312.length == 0)
            {
               finalizeLoadingEventDelegate();
               debug("All libraries loaded, Core is now running");
            }
         }
      }
      
      override public function registerUpdateReceiver(param1:_SafeCls_64, param2:uint) : void
      {
         removeUpdateReceiver(param1);
         param2 = uint(param2 >= 3 ? 3 - 1 : param2);
         var _loc3_:int = int(_SafeStr_5071 ? 2 : _SafeStr_7020 & 0x0F);
         if(_loc3_ == 4)
         {
            _SafeStr_5193[param2].push(new UpdateDelegate(param1,this,param2));
         }
         else
         {
            _SafeStr_5193[param2].push(param1);
         }
      }
      
      override public function removeUpdateReceiver(param1:_SafeCls_64) : void
      {
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:* = 0;
         if(disposed)
         {
            return;
         }
         var _loc3_:int = int(_SafeStr_5071 ? 2 : _SafeStr_7020 & 0x0F);
         _loc6_ = 0;
         while(_loc6_ < 3)
         {
            _loc4_ = _SafeStr_5193[_loc6_] as Array;
            if(_loc3_ == 4)
            {
               for each(var _loc2_ in _loc4_)
               {
                  if(_loc2_.receiver == param1)
                  {
                     _loc2_.dispose();
                     return;
                  }
               }
            }
            else
            {
               _loc5_ = _loc4_.indexOf(param1);
               if(_loc5_ > -1)
               {
                  _loc4_[_loc5_] = null;
                  return;
               }
            }
            _loc6_++;
         }
      }
      
      public function hibernate(param1:int, param2:int = 1) : void
      {
         if(!hibernating)
         {
            _SafeCls_309.stop();
            _hibernationLevel = param1;
            _hibernationUpdateFrequency = 1000 / param2;
         }
      }
      
      public function resume() : void
      {
         if(hibernating)
         {
            _SafeCls_309.start();
            _hibernationLevel = -1;
         }
      }
      
      private function get hibernating() : Boolean
      {
         return _hibernationLevel > -1;
      }
      
      private function get maxPriority() : uint
      {
         return hibernating ? _hibernationLevel + 1 : 3;
      }
      
      private function onEnterFrame(param1:Event) : void
      {
         if(_rebootOnNextFrame)
         {
            _SafeStr_5314.removeEventListener("enterFrame",onEnterFrame);
            _rebootOnNextFrame = false;
            events.dispatchEvent(new Event("COMPONENT_EVENT_REBOOT"));
            return;
         }
         var _loc3_:uint = uint(getTimer());
         var _loc2_:uint = _loc3_ - _lastUpdateTimeMs;
         if(!hibernating || _loc2_ > _hibernationUpdateFrequency)
         {
            _SafeStr_4787(_loc3_,_loc2_);
            _lastUpdateTimeMs = _loc3_;
         }
      }
      
      private function simpleFrameUpdateHandler(param1:uint, param2:uint) : void
      {
         var _loc4_:Array = null;
         var _loc3_:_SafeCls_64 = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         _loc7_ = 0;
         while(_loc7_ < maxPriority)
         {
            _SafeStr_5998[_loc7_] = 0;
            _loc4_ = _SafeStr_5193[_loc7_];
            _loc6_ = 0;
            _loc5_ = _loc4_.length;
            while(_loc6_ != _loc5_)
            {
               _loc3_ = _SafeCls_64(_loc4_[_loc6_]);
               if(_loc3_ == null || Boolean(_loc3_.disposed))
               {
                  _loc4_.splice(_loc6_,1);
                  _loc5_--;
               }
               else
               {
                  try
                  {
                     _loc3_.update(param2);
                  }
                  catch(e:Error)
                  {
                     _SafeCls_51.log(e.getStackTrace());
                     if(error("Error in update receiver \"" + getQualifiedClassName(_loc3_) + "\": " + e.message,true,e.errorID,e))
                     {
                        return;
                     }
                  }
                  _loc6_++;
               }
            }
            _loc7_++;
         }
      }
      
      private function complexFrameUpdateHandler(param1:uint, param2:uint) : void
      {
         var _loc11_:* = 0;
         var _loc6_:Array = null;
         var _loc4_:_SafeCls_64 = null;
         var _loc7_:* = 0;
         var _loc9_:* = 0;
         var _loc10_:Boolean = false;
         var _loc5_:* = 0;
         var _loc3_:Boolean = true;
         var _loc8_:uint = 1000 / _SafeStr_5314.stage.frameRate;
         _loc11_ = 0;
         while(_loc11_ < maxPriority)
         {
            _loc5_ = uint(getTimer());
            _loc10_ = false;
            if(_loc5_ - param1 > _loc8_)
            {
               if(_SafeStr_5998[_loc11_] < _loc11_)
               {
                  _SafeStr_5998[_loc11_]++;
                  _loc10_ = true;
               }
            }
            if(!_loc10_)
            {
               _SafeStr_5998[_loc11_] = 0;
               _loc6_ = _SafeStr_5193[_loc11_];
               _loc9_ = 0;
               _loc7_ = _loc6_.length;
               while(_loc9_ != _loc7_ && _loc3_)
               {
                  _loc4_ = _SafeCls_64(_loc6_[_loc9_]);
                  if(_loc4_ == null || Boolean(_loc4_.disposed))
                  {
                     _loc6_.splice(_loc9_,1);
                     _loc7_--;
                  }
                  else
                  {
                     try
                     {
                        _loc4_.update(param2);
                     }
                     catch(e:Error)
                     {
                        _SafeCls_51.log(e.getStackTrace());
                        if(error("Error in update receiver \"" + getQualifiedClassName(_loc4_) + "\": " + e,true,e.errorID,e))
                        {
                           _loc3_ = false;
                        }
                     }
                     _loc9_++;
                  }
               }
            }
            _loc11_++;
         }
      }
      
      private function profilerFrameUpdateHandler(param1:uint, param2:uint) : void
      {
         var _loc4_:Array = null;
         var _loc3_:_SafeCls_64 = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         _SafeStr_5071.start();
         _loc7_ = 0;
         while(_loc7_ < maxPriority)
         {
            _SafeStr_5998[_loc7_] = 0;
            _loc4_ = _SafeStr_5193[_loc7_];
            _loc6_ = 0;
            _loc5_ = _loc4_.length;
            while(_loc6_ != _loc5_)
            {
               _loc3_ = _SafeCls_64(_loc4_[_loc6_]);
               if(_loc3_ == null || Boolean(_loc3_.disposed))
               {
                  _loc4_.splice(_loc6_,1);
                  _loc5_--;
               }
               else
               {
                  try
                  {
                     _SafeStr_5071.update(_loc3_,param2);
                  }
                  catch(e:Error)
                  {
                     if(error("Error in update receiver \"" + getQualifiedClassName(_loc3_) + "\": " + e.message,true,e.errorID,e))
                     {
                        return;
                     }
                  }
                  _loc6_++;
               }
            }
            _loc7_++;
         }
         _SafeStr_5071.stop();
      }
      
      private function experimentalFrameUpdateHandler(param1:uint, param2:uint) : void
      {
         var _loc5_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc3_ = _SafeStr_5193[_loc5_];
            _loc4_ = _loc3_.length - 1;
            while(_loc4_ > -1)
            {
               if(_loc3_[_loc4_].disposed)
               {
                  _loc3_.splice(_loc4_,1);
               }
               _loc4_--;
            }
            _loc5_++;
         }
      }
      
      private function debugFrameUpdateHandler(param1:uint, param2:uint) : void
      {
         var _loc4_:Array = null;
         var _loc3_:_SafeCls_64 = null;
         var _loc5_:* = 0;
         var _loc6_:* = 0;
         var _loc7_:* = 0;
         _loc7_ = 0;
         while(_loc7_ < maxPriority)
         {
            _SafeStr_5998[_loc7_] = 0;
            _loc4_ = _SafeStr_5193[_loc7_];
            _loc6_ = 0;
            _loc5_ = _loc4_.length;
            while(_loc6_ != _loc5_)
            {
               _loc3_ = _SafeCls_64(_loc4_[_loc6_]);
               if(_loc3_ == null || Boolean(_loc3_.disposed))
               {
                  _loc4_.splice(_loc6_,1);
                  _loc5_--;
               }
               else
               {
                  try
                  {
                     _loc3_.update(param2);
                  }
                  catch(e:Error)
                  {
                     error("Error in update receiver \"" + getQualifiedClassName(_loc3_) + "\": " + e,false,e.errorID,e);
                  }
                  _loc6_++;
               }
            }
            _loc7_++;
         }
      }
      
      public function setProfilerMode(param1:Boolean) : void
      {
         var _loc3_:Array = null;
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(param1)
         {
            _SafeStr_4787 = profilerFrameUpdateHandler;
            if(!_SafeStr_5071 || _SafeStr_5071.disposed)
            {
               _SafeStr_5071 = new Profiler(this);
            }
            attachComponent(_SafeStr_5071,[new IIDProfiler()]);
            _loc5_ = 0;
            while(_loc5_ < 3)
            {
               _loc3_ = _SafeStr_5193[_loc5_];
               _loc4_ = _loc3_.length - 1;
               while(_loc4_ > -1)
               {
                  _loc2_ = _loc3_[_loc4_];
                  if(_loc2_ is UpdateDelegate)
                  {
                     _loc3_[_loc4_] = UpdateDelegate(_loc2_).receiver;
                     UpdateDelegate(_loc2_).dispose();
                  }
                  _loc4_--;
               }
               _loc5_++;
            }
         }
         else
         {
            detachComponent(_SafeStr_5071);
            switch(_SafeStr_7020 & 0x0F)
            {
               case 0:
                  _SafeStr_4787 = simpleFrameUpdateHandler;
                  break;
               case 1:
                  _SafeStr_4787 = complexFrameUpdateHandler;
                  break;
               case 4:
                  _SafeStr_4787 = experimentalFrameUpdateHandler;
                  _loc5_ = 0;
                  while(_loc5_ < 3)
                  {
                     _loc3_ = _SafeStr_5193[_loc5_];
                     _loc4_ = _loc3_.length - 1;
                     while(_loc4_ > -1)
                     {
                        _loc2_ = _loc3_[_loc4_];
                        if(_loc2_ is _SafeCls_64)
                        {
                           _loc3_[_loc4_] = new UpdateDelegate(_SafeCls_64(_loc2_),this,_loc5_);
                        }
                        _loc4_--;
                     }
                     _loc5_++;
                  }
                  break;
               default:
                  _SafeStr_4787 = debugFrameUpdateHandler;
            }
         }
      }
      
      public function set errorLogger(param1:_SafeCls_59) : void
      {
         if(_SafeStr_8150 != null)
         {
            _SafeStr_8150.errorLogger = param1;
         }
      }
      
      public function reboot() : void
      {
         _rebootOnNextFrame = true;
      }
   }
}

import flash.events.Event;
import flash.utils.getQualifiedClassName;
import flash.utils.getTimer;

class UpdateDelegate implements _SafeCls_47
{
   
   private var _receiver:_SafeCls_64;
   
   private var _context:_SafeCls_54;
   
   private var _priority:int;
   
   private var _lastUpdateTimeMs:uint;
   
   private var _framesSkipped:uint = 0;
   
   public function UpdateDelegate(param1:_SafeCls_64, param2:_SafeCls_54, param3:int)
   {
      super();
      if(param2 && param1)
      {
         _receiver = param1;
         _context = param2;
         _priority = param3;
         param2.displayObjectContainer.stage.addEventListener(_priority == 0 ? "exitFrame" : "enterFrame",onFrameUpdate);
         _lastUpdateTimeMs = getTimer();
      }
   }
   
   public function get priority() : int
   {
      return _priority;
   }
   
   public function get receiver() : _SafeCls_64
   {
      return _receiver;
   }
   
   public function get disposed() : Boolean
   {
      return _receiver ? _receiver.disposed : true;
   }
   
   public function dispose() : void
   {
      if(_receiver)
      {
         _receiver = null;
         _context.displayObjectContainer.stage.removeEventListener(_priority == 0 ? "exitFrame" : "enterFrame",onFrameUpdate);
         _context = null;
      }
   }
   
   private function onFrameUpdate(param1:Event) : void
   {
      var _loc2_:* = 0;
      if(!disposed)
      {
         _loc2_ = uint(getTimer());
         var _loc3_:uint = _loc2_ - _lastUpdateTimeMs;
         _lastUpdateTimeMs = _loc2_;
         if(_priority > 0 && _framesSkipped < _priority)
         {
            if(_loc3_ > 1000 / _context.displayObjectContainer.stage.frameRate)
            {
               _framesSkipped = Number(_framesSkipped) + 1;
               return;
            }
         }
         _framesSkipped = 0;
         try
         {
            _receiver.update(_loc3_);
         }
         catch(e:Error)
         {
            _context.error("Error in update receiver \"" + getQualifiedClassName(_receiver) + "\": " + e.message,true,e.errorID,e);
         }
      }
   }
}

/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_46 = "_-z1Z"
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_53 = "_-M1L"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_56 = "_-Q1w"
 * @identifier _SafeCls_57 = "_-41t"
 * @identifier _SafeCls_58 = "_-4v"
 * @identifier _SafeCls_59 = "_-cs"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_78 = "_-kK"
 * @identifier _SafeCls_91 = "_-x16"
 * @identifier _SafeCls_309 = "_-se"
 * @identifier _SafeStr_4787 = "_-j5"
 * @identifier _SafeStr_4814 = "_-uO"
 * @identifier _SafeStr_4998 = "_-u1G"
 * @identifier _SafeStr_5071 = "_-5D"
 * @identifier _SafeStr_5193 = "_-u1Y"
 * @identifier _SafeStr_5312 = "_-FT"
 * @identifier _SafeStr_5314 = "_-g1Z"
 * @identifier _SafeStr_5998 = "_-M2D"
 * @identifier _SafeStr_6205 = "_-W16"
 * @identifier _SafeStr_7020 = "_-E2G"
 * @identifier _SafeStr_8150 = "_-62e"
 * @identifier _SafeStr_8960 = "_-O4"
 */
