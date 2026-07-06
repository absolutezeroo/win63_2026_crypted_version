package com.sulake.habbo.roomevents.wired_setup
{
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.AdvancedSettingsWrapperPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FooterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FramePreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.HeaderPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.InputSourceSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   
   public class WiredConfigurationCache
   {
      
      private var _frame:FramePreset;
      
      private var _headerPreset:HeaderPreset;
      
      private var _SafeStr_5048:CheckboxGroupPreset;
      
      private var _SafeStr_6390:SectionPreset;
      
      private var _SafeStr_5354:SliderSection;
      
      private var _initialWidth:int;
      
      private var _SafeStr_5845:AdvancedSettingsWrapperPreset;
      
      private var _SafeStr_5080:RadioGroupPreset;
      
      private var _SafeStr_4793:Vector.<InputSourceSection>;
      
      private var _SafeStr_6152:FooterPreset;
      
      public function WiredConfigurationCache(param1:FramePreset, param2:HeaderPreset, param3:CheckboxGroupPreset, param4:SectionPreset, param5:SliderSection, param6:AdvancedSettingsWrapperPreset, param7:RadioGroupPreset, param8:Vector.<InputSourceSection>, param9:FooterPreset, param10:int)
      {
         super();
         _frame = param1;
         _headerPreset = param2;
         _SafeStr_5048 = param3;
         _SafeStr_6390 = param4;
         _SafeStr_5354 = param5;
         _SafeStr_5845 = param6;
         _SafeStr_5080 = param7;
         _SafeStr_4793 = param8;
         _SafeStr_6152 = param9;
         _initialWidth = param10;
      }
      
      public function get frame() : FramePreset
      {
         return _frame;
      }
      
      public function get headerPreset() : HeaderPreset
      {
         return _headerPreset;
      }
      
      public function get selectorOptionsPreset() : CheckboxGroupPreset
      {
         return _SafeStr_5048;
      }
      
      public function get furniPicksSectionPreset() : SectionPreset
      {
         return _SafeStr_6390;
      }
      
      public function get delayPreset() : SliderSection
      {
         return _SafeStr_5354;
      }
      
      public function get advancedSettingsWrapperPreset() : AdvancedSettingsWrapperPreset
      {
         return _SafeStr_5845;
      }
      
      public function get conditionQuantifierOptions() : RadioGroupPreset
      {
         return _SafeStr_5080;
      }
      
      public function get inputSourcePresets() : Vector.<InputSourceSection>
      {
         return _SafeStr_4793;
      }
      
      public function get footerPreset() : FooterPreset
      {
         return _SafeStr_6152;
      }
      
      public function get initialWidth() : int
      {
         return _initialWidth;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4793 = "_-L23"
 * @identifier _SafeStr_5048 = "_-x1Z"
 * @identifier _SafeStr_5080 = "_-62k"
 * @identifier _SafeStr_5354 = "_-L2m"
 * @identifier _SafeStr_5845 = "_-g2"
 * @identifier _SafeStr_6152 = "_-c1A"
 * @identifier _SafeStr_6390 = "_-B1O"
 */
