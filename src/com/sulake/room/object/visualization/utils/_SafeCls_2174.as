package com.sulake.room.object.visualization.utils
{
   import com.sulake.core.assets._SafeCls_76;
   import flash.display.BitmapData;
   
   public interface _SafeCls_2174
   {
      
      function dispose() : void;
      
      function set assetLibrary(param1:_SafeCls_76) : void;
      
      function get assetLibrary() : _SafeCls_76;
      
      function addReference() : void;
      
      function removeReference() : void;
      
      function getReferenceCount() : int;
      
      function getLastReferenceTimeStamp() : int;
      
      function define(param1:XML) : Boolean;
      
      function getAsset(param1:String) : _SafeCls_3904;
      
      function getAssetWithPalette(param1:String, param2:String) : _SafeCls_3904;
      
      function getPaletteNames() : Array;
      
      function getPaletteColors(param1:String) : Array;
      
      function getPaletteXML(param1:String) : XML;
      
      function addAsset(param1:String, param2:BitmapData, param3:Boolean, param4:int = 0, param5:int = 0, param6:Boolean = false, param7:Boolean = false) : Boolean;
      
      function disposeAsset(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_2174 = "_-y1G"
 * @identifier _SafeCls_3904 = "_-E2I"
 */
