package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons
{
   public class TabButtonConfig
   {
      
      private var _SafeStr_10078:int;
      
      private var _assetUri:String;
      
      private var _SafeStr_10041:String;
      
      private var _SafeStr_9937:Function;
      
      public function TabButtonConfig(param1:int, param2:String, param3:String, param4:Function)
      {
         super();
         _SafeStr_10078 = param1;
         _assetUri = param2;
         _SafeStr_10041 = param3;
         _SafeStr_9937 = param4;
      }
      
      public function get tabId() : int
      {
         return _SafeStr_10078;
      }
      
      public function get assetUri() : String
      {
         return _assetUri;
      }
      
      public function get tooltipCaption() : String
      {
         return _SafeStr_10041;
      }
      
      public function get filteredVariables() : Function
      {
         return _SafeStr_9937;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9937 = "_-i1U"
 * @identifier _SafeStr_10041 = "_-C6"
 * @identifier _SafeStr_10078 = "_-21f"
 */
