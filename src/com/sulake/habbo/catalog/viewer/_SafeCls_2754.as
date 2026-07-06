package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   
   public interface _SafeCls_2754 extends _SafeCls_47
   {
      
      function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void;
      
      function activate() : void;
      
      function get products() : Vector.<_SafeCls_1970>;
      
      function get firstProduct() : _SafeCls_1970;
      
      function set view(param1:_SafeCls_1828) : void;
      
      function get view() : _SafeCls_1828;
      
      function set grid(param1:IItemGrid) : void;
      
      function setClubIconLevel(param1:int) : void;
      
      function get offer() : _SafeCls_1800;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2754 = "_-1p"
 */
