package com.sulake.habbo.toolbar.abstractsubmenu
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_3424 extends _SafeCls_47
   {
      
      function getIconPosition(param1:String) : Rectangle;
      
      function getIcon(param1:String) : _SafeCls_1728;
      
      function getUnseenItemCounter(param1:String) : _SafeCls_1828;
      
      function setUnseenItemCount(param1:String, param2:int) : void;
      
      function toggleVisibility() : void;
      
      function reposition() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3424 = "_-W1N"
 */
