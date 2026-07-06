package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import flash.events.Event;
   
   public interface _SafeCls_2128
   {
      
      function dispose() : void;
      
      function init() : void;
      
      function closed() : void;
      
      function dispatchWidgetEvent(param1:Event) : Boolean;
      
      function get window() : _SafeCls_1828;
      
      function get viewer() : _SafeCls_2234;
      
      function get pageId() : int;
      
      function get offers() : Vector.<_SafeCls_1800>;
      
      function get localization() : _SafeCls_1886;
      
      function get layoutCode() : String;
      
      function get hasLinks() : Boolean;
      
      function get links() : Array;
      
      function selectOffer(param1:int) : void;
      
      function replaceOffers(param1:Vector.<_SafeCls_1800>, param2:Boolean = false) : void;
      
      function updateLimitedItemsLeft(param1:int, param2:int) : void;
      
      function get acceptSeasonCurrencyAsCredits() : Boolean;
      
      function get allowDragging() : Boolean;
      
      function set searchPageId(param1:int) : void;
      
      function get mode() : int;
      
      function get isBuilderPage() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1886 = "_-x18"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2234 = "_-01Q"
 */
