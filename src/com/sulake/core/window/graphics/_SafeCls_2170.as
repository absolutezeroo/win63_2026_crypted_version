package com.sulake.core.window.graphics
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_1728;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_2170 extends _SafeCls_47
   {
      
      function set debug(param1:Boolean) : void;
      
      function render() : void;
      
      function addToRenderQueue(param1:_SafeCls_1728, param2:Rectangle, param3:uint) : void;
      
      function flushRenderQueue() : void;
      
      function invalidate(param1:_SafeCls_1954, param2:Rectangle) : void;
      
      function getDrawBufferForRenderable(param1:_SafeCls_1728) : BitmapData;
      
      function purge(param1:_SafeCls_1728 = null, param2:Boolean = true) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2170 = "_-B2p"
 */
