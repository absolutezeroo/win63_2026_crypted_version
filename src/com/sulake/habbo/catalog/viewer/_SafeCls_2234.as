package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import flash.events.Event;
   
   public interface _SafeCls_2234
   {
      
      function showCatalogPage(param1:int, param2:String, param3:_SafeCls_1886, param4:Vector.<_SafeCls_1800>, param5:int, param6:Boolean) : void;
      
      function dispatchWidgetEvent(param1:Event) : Boolean;
      
      function get catalog() : IHabboCatalog;
      
      function get catalogType() : String;
      
      function get mainContainer() : _SafeCls_1828;
      
      function get roomEngine() : IRoomEngine;
      
      function dispose() : void;
      
      function getCurrentLayoutCode() : String;
      
      function get viewerTags() : Array;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1886 = "_-x18"
 * @identifier _SafeCls_2234 = "_-01Q"
 */
