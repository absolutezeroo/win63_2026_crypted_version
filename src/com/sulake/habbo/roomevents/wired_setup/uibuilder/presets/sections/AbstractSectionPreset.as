package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AbstractSectionPreset extends WiredUIPreset
   {
      
      protected var _SafeStr_5418:SectionPreset;
      
      public function AbstractSectionPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
      }
      
      protected function initializeSection(param1:String, param2:WiredUIPreset, param3:SectionParam = null) : void
      {
         _SafeStr_5418 = _SafeStr_4640.createSection(param1,param2,param3);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_5418.window;
      }
      
      public function set sectionTitle(param1:String) : void
      {
         _SafeStr_5418.titleText = param1;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_5418.resizeToWidth(param1);
      }
      
      public function set splitterVisible(param1:Boolean) : void
      {
         _SafeStr_5418.splitterVisible = param1;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_5418];
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_5418 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_5418 = "_-2H"
 */
