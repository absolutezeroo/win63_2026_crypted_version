package
{
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_57;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_53;
   import com.sulake.core.utils._SafeCls_91;
   import flash.display.DisplayObjectContainer;
   import flash.events.IEventDispatcher;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   import flash.utils.Dictionary;
   
   public class FakeContext implements _SafeCls_57
   {
      
      private var _SafeStr_4546:IEventDispatcher;
      
      private var _assets:AssetLibraryCollection;
      
      private var _SafeStr_5128:_SafeCls_49;
      
      private var _SafeStr_4998:Dictionary;
      
      public function FakeContext(param1:Dictionary)
      {
         super();
         _SafeStr_4546 = new EventDispatcherWrapper();
         _assets = new AssetLibraryCollection("fakeAssetCollection");
         _SafeStr_4998 = param1;
      }
      
      public function get assets() : _SafeCls_76
      {
         return _assets;
      }
      
      public function get events() : IEventDispatcher
      {
         return _SafeStr_4546;
      }
      
      public function get root() : _SafeCls_54
      {
         return null;
      }
      
      public function error(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : Boolean
      {
         return false;
      }
      
      public function getLastErrorMessage() : String
      {
         return "";
      }
      
      public function debug(param1:String) : void
      {
      }
      
      public function getLastDebugMessage() : String
      {
         return "";
      }
      
      public function warning(param1:String) : void
      {
      }
      
      public function getLastWarningMessage() : String
      {
         return "";
      }
      
      public function get displayObjectContainer() : DisplayObjectContainer
      {
         return null;
      }
      
      public function loadFromFile(param1:URLRequest, param2:LoaderContext) : _SafeCls_91
      {
         return null;
      }
      
      public function attachComponent(param1:_SafeCls_50, param2:Array) : void
      {
      }
      
      public function detachComponent(param1:_SafeCls_50) : void
      {
      }
      
      public function prepareComponent(param1:Class, param2:uint = 0, param3:ApplicationDomain = null) : IUnknown
      {
         return null;
      }
      
      public function prepareAssetLibrary(param1:XML, param2:Class) : Boolean
      {
         return false;
      }
      
      public function registerUpdateReceiver(param1:_SafeCls_64, param2:uint) : void
      {
      }
      
      public function removeUpdateReceiver(param1:_SafeCls_64) : void
      {
      }
      
      public function toXMLString(param1:uint = 0) : String
      {
         return "";
      }
      
      public function queueInterface(param1:IID, param2:Function = null) : IUnknown
      {
         return null;
      }
      
      public function release(param1:IID) : uint
      {
         return 0;
      }
      
      public function dispose() : void
      {
         _assets.dispose();
         _SafeStr_4546 = null;
         _assets = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function injectDependencies(param1:_SafeCls_50) : void
      {
      }
      
      public function get configuration() : _SafeCls_49
      {
         return _SafeStr_5128;
      }
      
      public function set configuration(param1:_SafeCls_49) : void
      {
         _SafeStr_5128 = param1;
      }
      
      public function addLinkEventTracker(param1:ILinkEventTracker) : void
      {
      }
      
      public function removeLinkEventTracker(param1:ILinkEventTracker) : void
      {
      }
      
      public function createLinkEvent(param1:String) : void
      {
      }
      
      public function get linkEventTrackers() : Vector.<ILinkEventTracker>
      {
         return null;
      }
      
      public function initialize() : void
      {
      }
      
      public function purge() : void
      {
      }
      
      public function hibernate(param1:int, param2:int = 1) : void
      {
      }
      
      public function resume() : void
      {
      }
      
      public function readConfigDocument(param1:XML, param2:IEventDispatcher = null) : void
      {
      }
      
      public function writeDictionaryToProxy(param1:String, param2:Dictionary) : Boolean
      {
         return false;
      }
      
      public function readDictionaryFromProxy(param1:String) : Dictionary
      {
         return new Dictionary();
      }
      
      public function writeXMLToProxy(param1:String, param2:XML) : Boolean
      {
         return false;
      }
      
      public function readXMLFromProxy(param1:String) : XML
      {
         return new XML();
      }
      
      public function readStringFromProxy(param1:String) : String
      {
         return "";
      }
      
      public function writeStringToProxy(param1:String, param2:String) : Boolean
      {
         return false;
      }
      
      public function getNumberOfFilesPending() : uint
      {
         return 0;
      }
      
      public function getNumberOfFilesLoaded() : uint
      {
         return 0;
      }
      
      public function setProfilerMode(param1:Boolean) : void
      {
      }
      
      public function get arguments() : Dictionary
      {
         return _SafeStr_4998;
      }
      
      public function clearArguments() : void
      {
         _SafeStr_4998 = new Dictionary();
      }
      
      public function propertyExists(param1:String) : Boolean
      {
         return false;
      }
      
      public function getProperty(param1:String, param2:Dictionary = null) : String
      {
         return "";
      }
      
      public function setProperty(param1:String, param2:String, param3:Boolean = false, param4:Boolean = false) : void
      {
      }
      
      public function getBoolean(param1:String) : Boolean
      {
         return false;
      }
      
      public function getInteger(param1:String, param2:int) : int
      {
         return 0;
      }
      
      public function interpolate(param1:String) : String
      {
         return "";
      }
      
      public function updateUrlProtocol(param1:String) : String
      {
         return "";
      }
      
      public function get fileProxy() : _SafeCls_53
      {
         return undefined;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_53 = "_-M1L"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_57 = "_-41t"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_91 = "_-x16"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4998 = "_-u1G"
 * @identifier _SafeStr_5128 = "_-f1i"
 */
