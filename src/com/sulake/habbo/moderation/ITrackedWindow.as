package com.sulake.habbo.moderation
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components._SafeCls_2110;
   
   public interface ITrackedWindow extends _SafeCls_47
   {
      
      function getType() : int;
      
      function getId() : String;
      
      function getFrame() : _SafeCls_2110;
      
      function show() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2110 = "_-B25"
 */
