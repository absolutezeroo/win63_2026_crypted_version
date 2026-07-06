package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetToggleEvent extends Event
   {
      
      private var _SafeStr_8942:String;
      
      private var _SafeStr_5833:Boolean;
      
      public function CatalogWidgetToggleEvent(param1:String, param2:Boolean, param3:Boolean = false, param4:Boolean = false)
      {
         super("CWE_TOGGLE",param3,param4);
         _SafeStr_8942 = param1;
         _SafeStr_5833 = param2;
      }
      
      public function get widgetId() : String
      {
         return _SafeStr_8942;
      }
      
      public function get enabled() : Boolean
      {
         return _SafeStr_5833;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5833 = "_-nt"
 * @identifier _SafeStr_8942 = "_-iX"
 */
