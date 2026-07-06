package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ContainerButtonPreset extends PaddedContainerPreset
   {
      
      private var _SafeStr_6330:Function;
      
      public function ContainerButtonPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset, param5:Function, param6:Boolean = true)
      {
         super(param1,param2,param3,param4,param3.containerButtonPaddingLeft,param3.containerButtonPaddingTop,param3.containerButtonPaddingLeft,param3.containerButtonPaddingTop,param3.createContainerButton(),param6);
         _SafeStr_6330 = param5;
         button.addEventListener("WME_CLICK",buttonClicked);
      }
      
      private function buttonClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6330 != null)
         {
            _SafeStr_6330();
         }
      }
      
      private function get button() : _SafeCls_2168
      {
         return _window as _SafeCls_2168;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeStr_6330 = "_-cC"
 */
