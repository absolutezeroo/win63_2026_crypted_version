package com.sulake.core.window.components
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.utils.IMargins;
   
   public interface _SafeCls_2110 extends _SafeCls_1828
   {
      
      function get title() : ILabelWindow;
      
      function get header() : _SafeCls_1906;
      
      function get content() : _SafeCls_1828;
      
      function get margins() : IMargins;
      
      function get scaler() : IScalerWindow;
      
      function resizeToFitContent() : void;
      
      function set helpButtonAction(param1:Function) : void;
      
      function get helpPage() : String;
      
      function set helpPage(param1:String) : void;
      
      function get menuButton() : _SafeCls_3789;
      
      function get menuButtonVisible() : Boolean;
      
      function set menuButtonVisible(param1:Boolean) : *;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1906 = "_-n"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3789 = "_-S2v"
 */
