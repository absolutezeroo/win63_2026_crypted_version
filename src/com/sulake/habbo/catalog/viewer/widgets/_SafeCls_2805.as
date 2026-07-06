package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import flash.events.IEventDispatcher;
   
   public interface _SafeCls_2805
   {
      
      function set page(param1:_SafeCls_2128) : void;
      
      function set events(param1:IEventDispatcher) : void;
      
      function get window() : _SafeCls_1828;
      
      function get events() : IEventDispatcher;
      
      function get page() : _SafeCls_2128;
      
      function dispose() : void;
      
      function init() : Boolean;
      
      function closed() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2805 = "_-U0"
 */
