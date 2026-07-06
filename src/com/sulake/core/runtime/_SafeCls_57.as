package com.sulake.core.runtime
{
   import com.sulake.core.utils._SafeCls_53;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public interface _SafeCls_57 extends _SafeCls_54, _SafeCls_49
   {
      
      function initialize() : void;
      
      function purge() : void;
      
      function hibernate(param1:int, param2:int = 1) : void;
      
      function resume() : void;
      
      function get fileProxy() : _SafeCls_53;
      
      function writeDictionaryToProxy(param1:String, param2:Dictionary) : Boolean;
      
      function readDictionaryFromProxy(param1:String) : Dictionary;
      
      function writeXMLToProxy(param1:String, param2:XML) : Boolean;
      
      function readXMLFromProxy(param1:String) : XML;
      
      function readStringFromProxy(param1:String) : String;
      
      function writeStringToProxy(param1:String, param2:String) : Boolean;
      
      function readConfigDocument(param1:XML, param2:IEventDispatcher = null) : void;
      
      function getNumberOfFilesPending() : uint;
      
      function getNumberOfFilesLoaded() : uint;
      
      function setProfilerMode(param1:Boolean) : void;
      
      function get arguments() : Dictionary;
      
      function clearArguments() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_53 = "_-M1L"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_57 = "_-41t"
 */
