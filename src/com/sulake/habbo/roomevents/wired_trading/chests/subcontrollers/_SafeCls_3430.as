package com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   
   public interface _SafeCls_3430 extends _SafeCls_47
   {
      
      function get type() : int;
      
      function get title() : String;
      
      function get view() : _SafeCls_1828;
      
      function get isEmpty() : Boolean;
      
      function get itemCount() : int;
      
      function clear() : void;
      
      function updateUI() : void;
      
      function get allowResizing() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3430 = "_-D2P"
 */
