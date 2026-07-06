package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.utils.IIterable;
   
   public interface IItemListWindow extends _SafeCls_1728, IScrollableWindow, IIterable
   {
      
      function get spacing() : int;
      
      function set spacing(param1:int) : void;
      
      function get scaleToFitItems() : Boolean;
      
      function set scaleToFitItems(param1:Boolean) : void;
      
      function get autoArrangeItems() : Boolean;
      
      function set autoArrangeItems(param1:Boolean) : void;
      
      function get resizeOnItemUpdate() : Boolean;
      
      function set resizeOnItemUpdate(param1:Boolean) : void;
      
      function get inverseResizeOnItemUpdate() : Boolean;
      
      function set inverseResizeOnItemUpdate(param1:Boolean) : void;
      
      function get numListItems() : int;
      
      function addListItem(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function addListItemAt(param1:_SafeCls_1728, param2:uint) : _SafeCls_1728;
      
      function getListItemAt(param1:uint) : _SafeCls_1728;
      
      function getListItemByID(param1:uint) : _SafeCls_1728;
      
      function getListItemByName(param1:String) : _SafeCls_1728;
      
      function getListItemByTag(param1:String) : _SafeCls_1728;
      
      function getListItemIndex(param1:_SafeCls_1728) : int;
      
      function removeListItem(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function removeListItemAt(param1:int) : _SafeCls_1728;
      
      function setListItemIndex(param1:_SafeCls_1728, param2:int) : void;
      
      function swapListItems(param1:_SafeCls_1728, param2:_SafeCls_1728) : void;
      
      function groupListItemsWithID(param1:uint, param2:Array, param3:int = 0) : uint;
      
      function groupListItemsWithTag(param1:String, param2:Array, param3:int = 0) : uint;
      
      function swapListItemsAt(param1:int, param2:int) : void;
      
      function removeListItems() : void;
      
      function destroyListItems() : void;
      
      function arrangeListItems() : void;
      
      function populate(param1:Array) : void;
      
      function get isPartOfGridWindow() : Boolean;
      
      function set isPartOfGridWindow(param1:Boolean) : void;
      
      function get scrollableWindow() : _SafeCls_1728;
      
      function scrollWithWheel(param1:Number, param2:Boolean) : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 */
