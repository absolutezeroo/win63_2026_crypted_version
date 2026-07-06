package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.utils.IIterable;
   
   public interface IItemGridWindow extends _SafeCls_1728, IScrollableWindow, IIterable
   {
      
      function get spacing() : int;
      
      function set spacing(param1:int) : void;
      
      function set verticalSpacing(param1:int) : void;
      
      function get scaleToFitItems() : Boolean;
      
      function set scaleToFitItems(param1:Boolean) : void;
      
      function get autoArrangeItems() : Boolean;
      
      function set autoArrangeItems(param1:Boolean) : void;
      
      function get resizeOnItemUpdate() : Boolean;
      
      function set resizeOnItemUpdate(param1:Boolean) : void;
      
      function get numColumns() : uint;
      
      function get numRows() : uint;
      
      function get numGridItems() : uint;
      
      function addGridItem(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function addGridItemAt(param1:_SafeCls_1728, param2:uint) : _SafeCls_1728;
      
      function getGridItemAt(param1:uint) : _SafeCls_1728;
      
      function getGridItemByID(param1:uint) : _SafeCls_1728;
      
      function getGridItemByName(param1:String) : _SafeCls_1728;
      
      function getGridItemByTag(param1:String) : _SafeCls_1728;
      
      function getGridItemIndex(param1:_SafeCls_1728) : int;
      
      function removeGridItem(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function removeGridItemAt(param1:int) : _SafeCls_1728;
      
      function setGridItemIndex(param1:_SafeCls_1728, param2:int) : void;
      
      function swapGridItems(param1:_SafeCls_1728, param2:_SafeCls_1728) : void;
      
      function swapGridItemsAt(param1:int, param2:int) : void;
      
      function removeGridItems() : void;
      
      function destroyGridItems() : void;
      
      function set shouldRebuildGridOnResize(param1:Boolean) : void;
      
      function get shouldRebuildGridOnResize() : Boolean;
      
      function rebuildGridStructure() : void;
      
      function set containerResizeToColumns(param1:Boolean) : void;
      
      function get containerResizeToColumns() : Boolean;
      
      function populate(param1:Array) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 */
