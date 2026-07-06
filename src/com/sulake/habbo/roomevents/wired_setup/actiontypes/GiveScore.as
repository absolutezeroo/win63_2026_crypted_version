package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValueCountOrUnlimited;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class GiveScore extends DefaultActionType
   {
      
      private static var _SafeStr_10394:int = 10;
      
      private static var _SafeStr_7097:int = _SafeStr_10394 + 1;
      
      private var _SafeStr_7880:SliderSection;
      
      private var _SafeStr_6846:SliderSection;
      
      private var _SafeStr_7368:RadioGroupPreset;
      
      public function GiveScore()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.GIVE_SCORE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7880 = param1.createSliderSection("wiredfurni.params.setpoints2","",SliderSection.CONVERTER_ECHO,1,1000,1);
         _SafeStr_6846 = param1.createSliderSection("wiredfurni.params.settimesingame","times",new SliderValueCountOrUnlimited(_SafeStr_7097),1,_SafeStr_7097,1,false);
         _SafeStr_7368 = param1.createRadioGroup([new RadioButtonParam(0,l("points_operation.0")),new RadioButtonParam(1,l("points_operation.1"))]);
         param3.addElements(_SafeStr_7880,_SafeStr_6846,param1.createSection(l("points_operation"),_SafeStr_7368));
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         var _loc4_:int = 0;
         if(_loc2_ < 0)
         {
            _loc2_ = -_loc2_;
            _loc4_ = 1;
         }
         _SafeStr_6846.visible = _loc3_ != 0;
         _SafeStr_7368.selected = _loc4_;
         _SafeStr_7880.value = _loc2_;
         _SafeStr_6846.value = _loc3_ == 0 ? _SafeStr_7097 : _loc3_;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:int = _SafeStr_7880.value;
         if(_SafeStr_7368.selected == 1)
         {
            _loc1_ = -_loc1_;
         }
         var _loc2_:int = int(_SafeStr_6846.value == _SafeStr_7097 ? 0 : _SafeStr_6846.value);
         return [_loc1_,_loc2_];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_6846 = "_-31e"
 * @identifier _SafeStr_7097 = "_-f1l"
 * @identifier _SafeStr_7368 = "_-v1O"
 * @identifier _SafeStr_7880 = "_-zz"
 * @identifier _SafeStr_10394 = "_-AO"
 */
