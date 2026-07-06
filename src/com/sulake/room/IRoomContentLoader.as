package com.sulake.room
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.visualization.utils._SafeCls_2174;
   import flash.events.IEventDispatcher;
   
   public interface IRoomContentLoader
   {
      
      function dispose() : void;
      
      function getPlaceHolderType(param1:String) : String;
      
      function getPlaceHolderTypes() : Array;
      
      function getContentType(param1:String) : String;
      
      function hasInternalContent(param1:String) : Boolean;
      
      function loadObjectContent(param1:String, param2:IEventDispatcher) : Boolean;
      
      function insertObjectContent(param1:int, param2:int, param3:_SafeCls_76) : Boolean;
      
      function getVisualizationType(param1:String) : String;
      
      function getLogicType(param1:String) : String;
      
      function hasVisualizationXML(param1:String) : Boolean;
      
      function getVisualizationXML(param1:String) : XML;
      
      function hasAssetXML(param1:String) : Boolean;
      
      function getAssetXML(param1:String) : XML;
      
      function hasLogicXML(param1:String) : Boolean;
      
      function getLogicXML(param1:String) : XML;
      
      function getGraphicAssetCollection(param1:String) : _SafeCls_2174;
      
      function roomObjectCreated(param1:IRoomObject, param2:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_2174 = "_-y1G"
 */
