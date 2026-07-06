package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.utils.ChronoFieldRangeFilter;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ChronoRangeFilterPreset extends WiredUIPreset
   {
      
      public static const MODE_SKIP:int = 0;
      
      public static const MODE_EXACT:int = 1;
      
      public static const MODE_RANGE:int = 2;
      
      private var _radioGroup:RadioGroupPreset;
      
      private var _SafeStr_5716:NumberInputPreset;
      
      private var _SafeStr_5991:NumberInputPreset;
      
      private var _SafeStr_6027:NumberInputPreset;
      
      private var _SafeStr_5242:int;
      
      public function ChronoRangeFilterPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:String, param6:String, param7:int, param8:int, param9:int, param10:int)
      {
         super(param1,param2,param3);
         _SafeStr_5242 = param7;
         _SafeStr_5716 = param2.createNumberInput(new NumberInputParam(param7,param8,param9,param10));
         _SafeStr_5991 = param2.createNumberInput(new NumberInputParam(param7,param8,param9,param10));
         _SafeStr_6027 = param2.createNumberInput(new NumberInputParam(param7,param8,param9,param10));
         var _loc11_:TextPreset = param2.createText("-",new TextParam(0));
         var _loc12_:SimpleListViewPreset = param2.createSimpleListView(false,[_SafeStr_5991,_loc11_,_SafeStr_6027],true);
         var _loc13_:Array = [new RadioButtonParam(0,param4),new RadioButtonParam(1,param5,_SafeStr_5716),new RadioButtonParam(2,param6,_loc12_)];
         _radioGroup = param2.createRadioGroup(_loc13_);
         _radioGroup.selected = 0;
      }
      
      public function applyFilter(param1:ChronoFieldRangeFilter) : void
      {
         if(!param1.useFilter)
         {
            _radioGroup.selected = 0;
            _SafeStr_5716.value = _SafeStr_5242;
            _SafeStr_5991.value = _SafeStr_5242;
            _SafeStr_6027.value = _SafeStr_5242;
            return;
         }
         if(param1.min == param1.max)
         {
            _radioGroup.selected = 1;
            _SafeStr_5716.value = param1.min;
            _SafeStr_5991.value = _SafeStr_5242;
            _SafeStr_6027.value = _SafeStr_5242;
            return;
         }
         _radioGroup.selected = 2;
         _SafeStr_5991.value = param1.min;
         _SafeStr_6027.value = param1.max;
         _SafeStr_5716.value = _SafeStr_5242;
      }
      
      public function getFilter(param1:String) : ChronoFieldRangeFilter
      {
         if(_radioGroup.selected == 0)
         {
            return new ChronoFieldRangeFilter(param1,false,_SafeStr_5242,_SafeStr_5242,_SafeStr_5242);
         }
         if(_radioGroup.selected == 1)
         {
            return new ChronoFieldRangeFilter(param1,true,_SafeStr_5716.value,_SafeStr_5716.value,_SafeStr_5242);
         }
         return new ChronoFieldRangeFilter(param1,true,_SafeStr_5991.value,_SafeStr_6027.value,_SafeStr_5242);
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _radioGroup.resizeToWidth(param1);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _radioGroup.window;
      }
      
      override protected function get childPresets() : Array
      {
         return [_radioGroup];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _radioGroup = null;
         _SafeStr_5716 = null;
         _SafeStr_5991 = null;
         _SafeStr_6027 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_5242 = "_-N2l"
 * @identifier _SafeStr_5716 = "_-W9"
 * @identifier _SafeStr_5991 = "_-oH"
 * @identifier _SafeStr_6027 = "_-nH"
 */
