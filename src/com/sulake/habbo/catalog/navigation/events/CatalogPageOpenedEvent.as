package com.sulake.habbo.catalog.navigation.events
{
   import flash.events.Event;
   
   public class CatalogPageOpenedEvent extends Event
   {
      
      public static const CATALOG_PAGE_OPENED:String = "CATALOG_PAGE_OPENED";
      
      private var _SafeStr_7494:int;
      
      private var _SafeStr_9065:String;
      
      public function CatalogPageOpenedEvent(param1:int, param2:String, param3:Boolean = false, param4:Boolean = false)
      {
         super("CATALOG_PAGE_OPENED",param3,param4);
         _SafeStr_7494 = param1;
         _SafeStr_9065 = param2;
      }
      
      public function get pageId() : int
      {
         return _SafeStr_7494;
      }
      
      public function get pageLocalization() : String
      {
         return _SafeStr_9065;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_9065 = "_-vG"
 */
