package com.sulake.core.window.services
{
   import com.sulake.core.window._SafeCls_1728;
   
   public interface IMouseListenerService
   {
      
      function get eventTypes() : Array;
      
      function get areaLimit() : uint;
      
      function set areaLimit(param1:uint) : void;
      
      function dispose() : void;
      
      function begin(param1:_SafeCls_1728, param2:uint = 0) : _SafeCls_1728;
      
      function end(param1:_SafeCls_1728) : _SafeCls_1728;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 */
