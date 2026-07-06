package com.sulake.core.runtime
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_91;
   import flash.display.DisplayObjectContainer;
   import flash.events.IEventDispatcher;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_54 extends IUnknown
   {
      
      function get assets() : _SafeCls_76;
      
      function get events() : IEventDispatcher;
      
      function get root() : _SafeCls_54;
      
      function error(param1:String, param2:Boolean, param3:int = -1, param4:Error = null) : Boolean;
      
      function getLastErrorMessage() : String;
      
      function debug(param1:String) : void;
      
      function getLastDebugMessage() : String;
      
      function warning(param1:String) : void;
      
      function getLastWarningMessage() : String;
      
      function get displayObjectContainer() : DisplayObjectContainer;
      
      function loadFromFile(param1:URLRequest, param2:LoaderContext) : _SafeCls_91;
      
      function attachComponent(param1:_SafeCls_50, param2:Array) : void;
      
      function detachComponent(param1:_SafeCls_50) : void;
      
      function prepareComponent(param1:Class, param2:uint = 0, param3:ApplicationDomain = null) : IUnknown;
      
      function prepareAssetLibrary(param1:XML, param2:Class) : Boolean;
      
      function registerUpdateReceiver(param1:_SafeCls_64, param2:uint) : void;
      
      function removeUpdateReceiver(param1:_SafeCls_64) : void;
      
      function toXMLString(param1:uint = 0) : String;
      
      function get configuration() : _SafeCls_49;
      
      function set configuration(param1:_SafeCls_49) : void;
      
      function addLinkEventTracker(param1:ILinkEventTracker) : void;
      
      function removeLinkEventTracker(param1:ILinkEventTracker) : void;
      
      function createLinkEvent(param1:String) : void;
      
      function get linkEventTrackers() : Vector.<ILinkEventTracker>;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_91 = "_-x16"
 */
