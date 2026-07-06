package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_2028;
   import com.sulake.core.window.utils._SafeCls_1989;
   
   public interface _SafeCls_2654 extends _SafeCls_2028, _SafeCls_1989
   {
      
      function get type() : String;
      
      function set type(param1:String) : void;
      
      function get badgeId() : String;
      
      function set badgeId(param1:String) : void;
      
      function get groupId() : int;
      
      function set groupId(param1:int) : void;
      
      function get glowColor() : int;
      
      function set glowColor(param1:int) : void;
      
      function playGlow(param1:uint, param2:int = 500, param3:Number = 1.04) : void;
      
      function clearGlow() : void;
      
      function refresh() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1989 = "_-01T"
 * @identifier _SafeCls_2028 = "_-72m"
 * @identifier _SafeCls_2654 = "_-nL"
 */
