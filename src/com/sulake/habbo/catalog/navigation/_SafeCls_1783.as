package com.sulake.habbo.catalog.navigation
{
   import _SafePkg_1716._SafeCls_3551;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import flash.utils.Dictionary;
   
   public interface _SafeCls_1783
   {
      
      function dispose() : void;
      
      function get catalog() : IHabboCatalog;
      
      function buildCatalogIndex(param1:_SafeCls_3551) : void;
      
      function showIndex() : void;
      
      function activateNode(param1:ICatalogNode) : void;
      
      function loadFrontPage() : void;
      
      function get initialized() : Boolean;
      
      function getNodesByOfferId(param1:int, param2:Boolean = false) : Vector.<ICatalogNode>;
      
      function getNodeByName(param1:String) : ICatalogNode;
      
      function getOptionalNodeByName(param1:String) : ICatalogNode;
      
      function getNodeById(param1:int, param2:ICatalogNode = null) : ICatalogNode;
      
      function openPage(param1:String) : void;
      
      function openPageById(param1:int, param2:int) : void;
      
      function openPageByOfferId(param1:int) : void;
      
      function deactivateCurrentNode() : void;
      
      function filter(param1:String, param2:Array, param3:Dictionary = null) : void;
      
      function get listTemplate() : _SafeCls_1728;
      
      function getItemTemplate(param1:int) : _SafeCls_1728;
      
      function get isDeepHierarchy() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1783 = "_-V3"
 * @identifier _SafeCls_3551 = "_-7g"
 * @identifier _SafePkg_1716 = "_-WU"
 */
