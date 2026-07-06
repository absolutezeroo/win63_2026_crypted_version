package com.sulake.habbo.help
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public interface INameChangeUI
   {
      
      function get localization() : _SafeCls_85;
      
      function get assets() : _SafeCls_76;
      
      function get myName() : String;
      
      function buildXmlWindow(param1:String, param2:uint = 1) : _SafeCls_1728;
      
      function checkName(param1:String) : void;
      
      function changeName(param1:String) : void;
      
      function showView() : void;
      
      function hideView() : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 */
