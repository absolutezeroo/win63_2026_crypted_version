package com.sulake.habbo.roomevents.wired_trading
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class UbuntuPresetManager extends PresetManager
   {
      
      private var _SafeStr_9815:WiredStyle;
      
      public function UbuntuPresetManager(param1:HabboUserDefinedRoomEvents)
      {
         super(param1);
         _SafeStr_9815 = param1.wiredCtrl.getStyleByName("ubuntu");
      }
      
      override public function get wiredStyle() : WiredStyle
      {
         return _SafeStr_9815;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9815 = "_-LG"
 */
