package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValuePulses;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_4331;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_4330;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SliderPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.events.Event;
   
   public class SliderSection extends AbstractSectionPreset
   {
      
      public static const CONVERTER_ECHO:_SafeCls_4330 = new _SafeCls_4331();
      
      public static const CONVERTER_PULSES:_SafeCls_4330 = new SliderValuePulses();
      
      private var _SafeStr_5787:SliderPreset;
      
      private var _SafeStr_8328:_SafeCls_4330;
      
      private var _localizationKey:String;
      
      private var _SafeStr_9951:String;
      
      private var _SafeStr_5808:NumberInputPreset;
      
      private var _ignoreListeners:Boolean;
      
      public function SliderSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:String, param6:_SafeCls_4330, param7:Number = 0, param8:Number = 1, param9:Number = 0, param10:Boolean = true, param11:SectionParam = null)
      {
         super(param1,param2,param3);
         _SafeStr_8328 = param6;
         _localizationKey = param4;
         _SafeStr_9951 = param5;
         _SafeStr_5787 = param2.createSliderPreset(param7,param8,param9);
         if(param10 && (!param11 || param11.headerOptionLeft == null))
         {
            _SafeStr_5808 = param2.createNumberInput(new NumberInputParam(0,param7,param8,40,param6.precision,param6.endsWithFive));
            _SafeStr_5808.onValueChange = onTextValueChange;
            if(param11 == null)
            {
               param11 = new SectionParam();
            }
            param11.headerOptionLeft = _SafeStr_5808;
            param11.titleYOffset = _SafeStr_4572.namedInputOffset;
         }
         initializeSection(param1.localization.getLocalization(param4),_SafeStr_5787,param11);
         if(!param10)
         {
            updateName();
         }
         _SafeStr_5787.addEventListener("change",onSliderChange);
      }
      
      private function onTextValueChange(param1:int) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         _ignoreListeners = true;
         _SafeStr_5787.value = param1;
         _ignoreListeners = false;
      }
      
      private function onSliderChange(param1:Event) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         if(_SafeStr_5808 != null)
         {
            _ignoreListeners = true;
            _SafeStr_5808.value = _SafeStr_5787.value;
            _ignoreListeners = false;
         }
         else
         {
            updateName();
         }
      }
      
      private function updateName() : void
      {
         sectionTitle = localizations.getLocalizationWithParams(_localizationKey,"",_SafeStr_9951,_SafeStr_8328.toString(value));
      }
      
      public function get value() : int
      {
         return _SafeStr_5787.value;
      }
      
      public function set value(param1:int) : void
      {
         _ignoreListeners = true;
         _SafeStr_5787.value = param1;
         if(_SafeStr_5808 != null)
         {
            _SafeStr_5808.value = param1;
         }
         updateName();
         _ignoreListeners = false;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_5787 = null;
         _SafeStr_8328 = null;
         _SafeStr_5808 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4330 = "_-e1z"
 * @identifier _SafeCls_4331 = "_-12A"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_5787 = "_-xf"
 * @identifier _SafeStr_5808 = "_-p1G"
 * @identifier _SafeStr_8328 = "_-5x"
 * @identifier _SafeStr_9951 = "_-EK"
 */
