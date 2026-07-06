package com.sulake.habbo.ui.widget.furniture.trophy
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.habbo.window._SafeCls_63;
   
   public interface ITrophyFurniWidget
   {
      
      function get assets() : _SafeCls_76;
      
      function get name() : String;
      
      function get date() : String;
      
      function get color() : int;
      
      function get frameTitle() : String;
      
      function get headerColor() : uint;
      
      function get backgroundTheme() : int;
      
      function get windowManager() : _SafeCls_63;
      
      function get message() : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 */
