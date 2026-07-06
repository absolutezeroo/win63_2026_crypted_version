package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_1728;
   import flash.geom.Rectangle;
   
   public interface IScrollableWindow extends _SafeCls_1728
   {
      
      function get scrollH() : Number;
      
      function get scrollV() : Number;
      
      function set scrollH(param1:Number) : void;
      
      function set scrollV(param1:Number) : void;
      
      function get maxScrollH() : int;
      
      function get maxScrollV() : int;
      
      function get visibleRegion() : Rectangle;
      
      function get scrollableRegion() : Rectangle;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 */
