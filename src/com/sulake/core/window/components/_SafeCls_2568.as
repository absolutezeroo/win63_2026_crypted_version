package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.utils.IIterable;
   
   public interface _SafeCls_2568 extends IInteractiveWindow, IIterable
   {
      
      function get selection() : int;
      
      function set selection(param1:int) : void;
      
      function get numMenuItems() : int;
      
      function addMenuItem(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function addMenuItemAt(param1:_SafeCls_1728, param2:int) : _SafeCls_1728;
      
      function getMenuItemIndex(param1:_SafeCls_1728) : int;
      
      function getMenuItemAt(param1:int) : _SafeCls_1728;
      
      function removeMenuItem(param1:_SafeCls_1728) : _SafeCls_1728;
      
      function removeMenuItemAt(param1:int) : _SafeCls_1728;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2568 = "_-I2q"
 */
