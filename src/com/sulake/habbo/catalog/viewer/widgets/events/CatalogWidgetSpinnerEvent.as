package com.sulake.habbo.catalog.viewer.widgets.events
{
   import flash.events.Event;
   
   public class CatalogWidgetSpinnerEvent extends Event
   {
      
      public static const VALUE_CHANGED:String = "CWSE_VALUE_CHANGED";
      
      public static const RESET:String = "CWSE_RESET";
      
      public static const SHOW:String = "CWSE_SHOW";
      
      public static const HIDE:String = "CWSE_HIDE";
      
      public static const _SafeStr_11131:String = "CWSE_SET_MAX";
      
      public static const SET_MIN:String = "CWSE_SET_MIN";
      
      private var _SafeStr_4717:int;
      
      private var _SafeStr_7288:Array;
      
      public function CatalogWidgetSpinnerEvent(param1:String, param2:int = 1, param3:Array = null)
      {
         super(param1);
         _SafeStr_4717 = param2;
         _SafeStr_7288 = param3;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function get skipSteps() : Array
      {
         return _SafeStr_7288;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_7288 = "_-g1z"
 * @identifier _SafeStr_11131 = "_-P1t"
 */
