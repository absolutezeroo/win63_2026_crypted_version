package com.sulake.core.utils
{
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import flash.display.DisplayObject;
   import flash.display.FrameLabel;
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.system.System;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_91 extends EventDispatcherWrapper implements _SafeCls_47
   {
      
      private static const LOG_LOADING:* = false;
      
      protected static const STATE_EVENT_COMPLETE:uint = 1;
      
      protected static const STATE_EVENT_INIT:uint = 2;
      
      protected static const STATE_EVENT_FRAME:uint = 4;
      
      protected static const STATE_ANALYZE:uint = 3;
      
      protected static const STATE_READY:uint = 7;
      
      public static const DEFAULT_MAX_RETRIES:int = 5;
      
      public static const LIBRARY_LOADER_FINALIZE:String = "LIBRARY_LOADER_FINALIZE";
      
      public static const USE_DOWNLOAD_THROTTLING:Boolean = true;
      
      public static const MAX_SIMULTANEOUS_DOWNLOADS:int = 6;
      
      private static var _SafeStr_7287:Array = [];
      
      private static var _SafeStr_6501:Array = [];
      
      protected var _SafeStr_4607:Loader;
      
      protected var _context:LoaderContext;
      
      protected var _status:int = 0;
      
      protected var _SafeStr_5270:URLRequest;
      
      protected var _SafeStr_5159:XML;
      
      protected var _SafeStr_5653:Class;
      
      protected var _SafeStr_5059:uint = 0;
      
      protected var _name:String;
      
      protected var _SafeStr_6382:Boolean = false;
      
      protected var _SafeStr_6205:Boolean = false;
      
      protected var _SafeStr_6010:Boolean = false;
      
      protected var _errorMsg:String = "";
      
      protected var _debugMsg:String = "";
      
      protected var _downloadStartTime:int;
      
      protected var _downloadEndTime:int;
      
      protected var _downloadRetriesLeft:int;
      
      protected var _SafeStr_10831:uint = 0;
      
      public function _SafeCls_91(param1:LoaderContext = null, param2:Boolean = false, param3:Boolean = false)
      {
         super();
         if(param1 == null)
         {
            _context = new LoaderContext();
            _context.applicationDomain = ApplicationDomain.currentDomain;
         }
         else
         {
            _context = param1;
         }
         _SafeStr_6010 = param2;
         _SafeStr_6205 = param3;
         _status = 0;
         _SafeStr_4607 = new Loader();
         _SafeStr_4607.contentLoaderInfo.addEventListener("init",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("complete",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("progress",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("unload",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("httpStatus",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("ioError",loadEventHandler);
         _SafeStr_4607.contentLoaderInfo.addEventListener("securityError",loadEventHandler);
      }
      
      protected static function addRequestCounterToUrlRequest(param1:URLRequest, param2:int) : void
      {
         var _loc3_:int = 0;
         var _loc6_:String = null;
         if(param1.url == null || param1.url == "")
         {
            return;
         }
         var _loc4_:Array = param1.url.split("?");
         var _loc5_:String = _loc4_[0];
         var _loc9_:String = _loc4_.length > 1 ? _loc4_[1] : "";
         var _loc10_:Array = _loc9_.split("&");
         var _loc8_:Boolean = false;
         _loc3_ = 0;
         while(_loc3_ < _loc10_.length)
         {
            _loc6_ = _loc10_[_loc3_];
            if(_loc6_.indexOf("counterparameter" + "=") >= 0)
            {
               _loc6_ = "counterparameter" + "=" + param2.toString();
               _loc10_[_loc3_] = _loc6_;
               _loc8_ = true;
               break;
            }
            _loc3_++;
         }
         if(!_loc8_)
         {
            _loc10_.push("counterparameter" + "=" + param2);
         }
         _loc3_ = 0;
         while(_loc3_ < _loc10_.length)
         {
            _loc5_ += (_loc3_ == 0 ? "?" : "&") + _loc10_[_loc3_];
            _loc3_++;
         }
         param1.url = _loc5_;
      }
      
      protected static function parseNameFromUrl(param1:String) : String
      {
         var _loc2_:int = 0;
         _loc2_ = param1.indexOf("?",0);
         if(_loc2_ > -1)
         {
            param1 = param1.slice(0,_loc2_);
         }
         _loc2_ = param1.lastIndexOf(".");
         if(_loc2_ > -1)
         {
            param1 = param1.slice(0,_loc2_);
         }
         _loc2_ = param1.lastIndexOf("/");
         if(_loc2_ > -1)
         {
            param1 = param1.slice(_loc2_ + 1,param1.length);
         }
         return param1;
      }
      
      protected static function queue(param1:_SafeCls_91) : void
      {
         if(_SafeStr_7287.indexOf(param1) == -1)
         {
            _SafeStr_7287.push(param1);
         }
         throttle();
      }
      
      protected static function throttle() : void
      {
         var _loc1_:_SafeCls_91 = null;
         var _loc2_:int = 0;
         _loc2_ = _SafeStr_6501.length - 1;
         while(_loc2_ > -1)
         {
            _loc1_ = _SafeStr_6501[_loc2_] as _SafeCls_91;
            if(_loc1_ && (_loc1_.ready || _loc1_.disposed))
            {
               _SafeStr_6501.splice(_loc2_,1);
            }
            _loc2_--;
         }
         while(_SafeStr_6501.length < 6 && _SafeStr_7287.length > 0)
         {
            _loc1_ = _SafeStr_7287.shift() as _SafeCls_91;
            if(!_loc1_.ready && !_loc1_.disposed)
            {
               _SafeStr_6501.push(_loc1_);
               _loc1_._SafeStr_4607.load(_loc1_._SafeStr_5270,_loc1_._context);
            }
         }
      }
      
      public function get url() : String
      {
         return _SafeStr_5270 ? _SafeStr_5270.url : null;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get ready() : Boolean
      {
         return _SafeStr_6382;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get domain() : ApplicationDomain
      {
         return _SafeStr_4607.contentLoaderInfo.applicationDomain;
      }
      
      public function get request() : URLRequest
      {
         return _SafeStr_5270;
      }
      
      public function get resource() : Class
      {
         return _SafeStr_5653;
      }
      
      public function get manifest() : XML
      {
         return _SafeStr_5159;
      }
      
      public function get bytesTotal() : uint
      {
         return _SafeStr_4607.contentLoaderInfo.bytesTotal;
      }
      
      public function get bytesLoaded() : uint
      {
         return _SafeStr_4607.contentLoaderInfo.bytesLoaded;
      }
      
      public function get elapsedTime() : uint
      {
         return _SafeStr_6382 ? _downloadEndTime - _downloadStartTime : getTimer() - _downloadStartTime;
      }
      
      public function get paused() : Boolean
      {
         return _SafeStr_6010;
      }
      
      protected function get content() : DisplayObject
      {
         if(Resources._SafeStr_4547(_name))
         {
            return Resources._SafeStr_4547(_name) as DisplayObject;
         }
         return _SafeStr_4607.content;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            dispatchEvent(new _SafeCls_78("LIBRARY_LOADER_EVENT_DISPOSE",_status,bytesTotal,bytesLoaded,elapsedTime));
            try
            {
               _SafeStr_4607.close();
            }
            catch(e:Error)
            {
            }
            try
            {
               _SafeStr_4607.unload();
            }
            catch(e:Error)
            {
            }
            _SafeStr_4607 = null;
            _context = null;
            _SafeStr_5653 = null;
            System.disposeXML(_SafeStr_5159);
            _SafeStr_5159 = null;
            super.dispose();
         }
      }
      
      public function load(param1:URLRequest, param2:int = 5) : void
      {
         _SafeStr_5270 = param1;
         _name = parseNameFromUrl(_SafeStr_5270.url);
         _SafeStr_6382 = false;
         _downloadRetriesLeft = param2;
         ErrorReportStorage.addDebugData("Library url","Library url " + param1.url);
         ErrorReportStorage.addDebugData("Library name","Library name " + _name);
         if(!_SafeStr_6010)
         {
            _SafeStr_6010 = true;
            resume();
         }
      }
      
      public function resume() : void
      {
         var _loc1_:Timer = null;
         if(_SafeStr_6010 && !_disposed)
         {
            _SafeStr_6010 = false;
            if(!_SafeStr_6382 && _SafeStr_5270)
            {
               _downloadEndTime = -1;
               _downloadStartTime = getTimer();
               if(hasDefinition(_name))
               {
                  _SafeCls_51.log("[LibraryLoader] Found in AIR: " + _name);
                  _loc1_ = new Timer(10,1);
                  _loc1_.addEventListener("timer",loadEventHandler);
                  _loc1_.start();
                  return;
               }
               queue(this);
            }
         }
      }
      
      protected function retry() : Boolean
      {
         if(!_SafeStr_6382 && !_disposed && _downloadRetriesLeft > 0)
         {
            try
            {
               _SafeStr_4607.close();
               _SafeStr_4607.unload();
            }
            catch(e:Error)
            {
            }
            addRequestCounterToUrlRequest(_SafeStr_5270,5 - _downloadRetriesLeft);
            _downloadRetriesLeft = _downloadRetriesLeft - 1;
            _SafeStr_5059 = 0;
            _SafeStr_4607.load(_SafeStr_5270,_context);
            return true;
         }
         return false;
      }
      
      public function hasDefinition(param1:String) : Boolean
      {
         if(Resources._SafeStr_4547(param1))
         {
            _SafeCls_51.log("[LibraryLoader] Definition in resources: " + param1);
            return true;
         }
         var _loc2_:Boolean = false;
         try
         {
            _loc2_ = _SafeStr_4607.contentLoaderInfo.applicationDomain.hasDefinition(param1);
         }
         catch(e:Error)
         {
         }
         return _loc2_;
      }
      
      public function getDefinition(param1:String) : Object
      {
         if(Resources._SafeStr_4547(param1))
         {
            return Resources._SafeStr_4547(param1);
         }
         var _loc2_:Object = null;
         try
         {
            if(_SafeStr_4607.contentLoaderInfo.applicationDomain.hasDefinition(param1))
            {
               _loc2_ = _SafeStr_4607.contentLoaderInfo.applicationDomain.getDefinition(param1);
            }
         }
         catch(e:Error)
         {
         }
         return _loc2_;
      }
      
      protected function loadEventHandler(param1:Event) : void
      {
         var _loc3_:Timer = null;
         var _loc2_:Boolean = false;
         switch(param1.type)
         {
            case "init":
               _SafeStr_5059 |= 2;
               break;
            case "complete":
               _SafeStr_5059 |= 1;
               break;
            case "httpStatus":
               _status = HTTPStatusEvent(param1).status;
               break;
            case "unload":
               debug("Load event UNLOAD for file \"" + url + "\"");
               dispatchEvent(new _SafeCls_78("LIBRARY_LOADER_EVENT_UNLOAD",_status,bytesTotal,bytesLoaded,elapsedTime));
               break;
            case "progress":
               dispatchEvent(new _SafeCls_78("LIBRARY_LOADER_EVENT_PROGRESS",_status,bytesTotal,bytesLoaded,elapsedTime));
               break;
            case "ioError":
               debug("Load event IO ERROR for file \"" + url + "\"");
               if(!handleHttpStatus(_status))
               {
                  _downloadEndTime = getTimer();
                  failure("IO Error, send or load operation failed for file \"" + url + "\"");
                  removeEventListeners();
               }
               break;
            case "securityError":
               _downloadEndTime = getTimer();
               failure("Security Error, security violation with file \"" + url + "\"");
               removeEventListeners();
               break;
            case "enterFrame":
               break;
            case "timer":
               _loc3_ = TimerEvent(param1).target as Timer;
               _loc3_.removeEventListener("timer",loadEventHandler);
               _loc3_.stop();
               if(!_disposed)
               {
                  _SafeStr_5059 = 7;
                  loadEventHandler(new Event("complete"));
               }
               return;
         }
         if(_SafeStr_5059 == 3)
         {
            if(analyzeLibrary())
            {
               _SafeStr_5059 |= 4;
            }
         }
         if(_SafeStr_5059 == 7)
         {
            _loc2_ = prepareLibrary();
            if(_loc2_)
            {
               _SafeStr_6382 = true;
               _downloadEndTime = getTimer();
               removeEventListeners();
               throttle();
               dispatchEvent(new _SafeCls_78("LIBRARY_LOADER_EVENT_COMPLETE",_status,bytesTotal,bytesLoaded,elapsedTime));
               dispatchEvent(new Event("LIBRARY_LOADER_FINALIZE"));
            }
         }
      }
      
      protected function analyzeLibrary() : Boolean
      {
         var _loc1_:MovieClip = null;
         var _loc3_:FrameLabel = null;
         var _loc4_:Array = null;
         var _loc2_:* = 0;
         if(content is MovieClip)
         {
            _loc1_ = content as MovieClip;
            _loc4_ = _loc1_.currentLabels;
            debug("\tLibrary \"" + _name + "\" is in frame " + _loc1_.currentFrame + "(" + _loc1_.currentLabel + ")");
            if(_loc4_.length > 1)
            {
               _loc2_ = 0;
               while(_loc2_ < _loc4_.length)
               {
                  _loc3_ = _loc4_[_loc2_] as FrameLabel;
                  if(_loc3_.name == _name)
                  {
                     if(_loc3_.frame != _loc1_.currentFrame)
                     {
                        _loc1_.addEventListener("enterFrame",loadEventHandler);
                        return false;
                     }
                  }
                  _loc2_++;
               }
            }
         }
         return true;
      }
      
      [SecureSWF(controlFlow="0")]
      protected function prepareLibrary() : Boolean
      {
         var _loc3_:ByteArray = null;
         _SafeStr_5653 = this.getDefinition(_name) as Class;
         if(_SafeStr_5653 == null)
         {
            if(!retry())
            {
               failure("Failed to find resource class \"" + _name + "\" from library " + _SafeStr_5270.url + "!");
            }
            return false;
         }
         var _loc1_:Boolean = true;
         var _loc2_:Class = null;
         try
         {
            _loc2_ = _SafeStr_5653.manifest as Class;
         }
         catch(e:Error)
         {
            if(!retry())
            {
               failure("Failed to find embedded manifest.xml from library " + _SafeStr_5270.url + "!");
            }
            _loc1_ = false;
         }
         if(_loc2_ == null || !_loc1_)
         {
            return false;
         }
         try
         {
            _loc3_ = new _loc2_() as ByteArray;
            _SafeStr_5159 = new XML(_loc3_.readUTFBytes(_loc3_.length));
         }
         catch(e:Error)
         {
            if(!retry())
            {
               failure("Failed to extract manifest.xml from library " + _name + "!\n" + e.message);
            }
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      protected function handleHttpStatus(param1:int) : Boolean
      {
         if(param1 == 0 || param1 >= 400)
         {
            if(retry())
            {
               return true;
            }
            failure("HTTP Error " + param1 + " \"" + _SafeStr_4607.contentLoaderInfo.url + "\"");
            removeEventListeners();
         }
         return false;
      }
      
      protected function removeEventListeners() : void
      {
         if(_SafeStr_4607)
         {
            if(_SafeStr_4607.content != null)
            {
               _SafeStr_4607.content.removeEventListener("enterFrame",loadEventHandler);
            }
            _SafeStr_4607.contentLoaderInfo.removeEventListener("init",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("complete",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("progress",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("unload",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("httpStatus",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("ioError",loadEventHandler);
            _SafeStr_4607.contentLoaderInfo.removeEventListener("securityError",loadEventHandler);
         }
      }
      
      protected function debug(param1:String) : void
      {
         _SafeCls_48.debug(param1);
         _debugMsg = param1;
         if(_SafeStr_6205)
         {
            dispatchEvent(new _SafeCls_78("LIBRARY_LOADER_EVENT_DEBUG",_status,bytesTotal,bytesLoaded,elapsedTime));
         }
      }
      
      protected function failure(param1:String) : void
      {
         _SafeCls_48.warning(param1);
         _errorMsg = param1;
         throttle();
         dispatchEvent(new _SafeCls_78("LIBRARY_LOADER_EVENT_ERROR",_status,bytesTotal,bytesLoaded,elapsedTime));
         dispatchEvent(new Event("LIBRARY_LOADER_FINALIZE"));
      }
      
      public function getLastDebugMessage() : String
      {
         return _debugMsg;
      }
      
      public function getLastErrorMessage() : String
      {
         return _errorMsg;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_78 = "_-kK"
 * @identifier _SafeCls_91 = "_-x16"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4607 = "_-4W"
 * @identifier _SafeStr_5059 = "_-9V"
 * @identifier _SafeStr_5159 = "_-qN"
 * @identifier _SafeStr_5270 = "_-K1y"
 * @identifier _SafeStr_5653 = "_-H2g"
 * @identifier _SafeStr_6010 = "_-A1a"
 * @identifier _SafeStr_6205 = "_-W16"
 * @identifier _SafeStr_6382 = "_-52V"
 * @identifier _SafeStr_6501 = "_-72N"
 * @identifier _SafeStr_7287 = "_-G1l"
 * @identifier _SafeStr_10831 = "_-Q8"
 */
