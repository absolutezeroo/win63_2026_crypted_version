package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import flash.display.BitmapData;
   
   public interface _SafeCls_1970 extends _SafeCls_1739, _SafeCls_47
   {
      
      function get productType() : String;
      
      function get productClassId() : int;
      
      function set extraParam(param1:String) : void;
      
      function get extraParam() : String;
      
      function get productCount() : int;
      
      function get productData() : _SafeCls_1908;
      
      function get furnitureData() : _SafeCls_2302;
      
      function get isUniqueLimitedItem() : Boolean;
      
      function get isColorable() : Boolean;
      
      function get uniqueLimitedItemSeriesSize() : int;
      
      function get uniqueLimitedItemsLeft() : int;
      
      function set uniqueLimitedItemsLeft(param1:int) : void;
      
      function initIcon(param1:_SafeCls_2754, param2:_SafeCls_1739 = null, param3:_SafeCls_67 = null, param4:_SafeCls_1800 = null, param5:_SafeCls_2133 = null, param6:IStuffData = null, param7:Function = null) : BitmapData;
      
      function set view(param1:_SafeCls_1828) : void;
      
      function set grid(param1:IItemGrid) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2754 = "_-1p"
 */
