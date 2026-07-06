package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.UsageInfoSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4109 extends DefaultAddonType
   {
      
      private static var _SafeStr_9615:int = 4;
      
      private static var _compareTypes:int = 3;
      
      private var _SafeStr_9536:UsageInfoSection;
      
      private var _SafeStr_7975:RadioGroupPreset;
      
      private var _SafeStr_5859:Vector.<NumberInputPreset>;
      
      public function _SafeCls_4109()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes.CONDITION_EVALUATION;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _compareTypes)
         {
            _SafeStr_5859[_loc3_].value = 0;
            _loc3_++;
         }
         var _loc4_:int = int(param1.intParams[0]);
         if(_loc4_ == -1)
         {
            _loc2_ = int(param1.intParams[1]);
            _loc5_ = int(param1.intParams[2]);
            _loc4_ = _SafeStr_9615 + _loc2_;
            if(_loc2_ >= 0 && _loc2_ < _SafeStr_5859.length)
            {
               _SafeStr_5859[_loc2_].value = _loc5_;
            }
         }
         _SafeStr_7975.selected = _loc4_;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         var _loc3_:int = _SafeStr_7975.selected;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         if(_loc3_ >= _SafeStr_9615)
         {
            _loc2_ = _loc3_ - _SafeStr_9615;
            _loc4_ = _SafeStr_5859[_loc2_].value;
            _loc3_ = -1;
         }
         _loc1_.push(_loc3_);
         _loc1_.push(_loc2_);
         _loc1_.push(_loc4_);
         return _loc1_;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:int = 0;
         _SafeStr_9536 = param1.createUsageInfoSection(l("cond_eval.note"));
         _SafeStr_5859 = new Vector.<NumberInputPreset>();
         _loc4_ = 0;
         while(_loc4_ < _compareTypes)
         {
            _SafeStr_5859.push(param1.createNumberInput(new NumberInputParam(0,0,1000,35,0,false,false)));
            _loc4_++;
         }
         _SafeStr_7975 = param1.createRadioGroup([new RadioButtonParam(0,l("eval_mode.0")),new RadioButtonParam(1,l("eval_mode.1")),new RadioButtonParam(2,l("eval_mode.2")),new RadioButtonParam(3,l("eval_mode.3")),new RadioButtonParam(4,l("eval_mode.cmp.0"),_SafeStr_5859[0]),new RadioButtonParam(5,l("eval_mode.cmp.1"),_SafeStr_5859[1]),new RadioButtonParam(6,l("eval_mode.cmp.2"),_SafeStr_5859[2])]);
         var _loc5_:SectionPreset = param1.createSection(l("eval_mode"),_SafeStr_7975);
         param3.addElements(_SafeStr_9536,_loc5_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4109 = "_-m1Y"
 * @identifier _SafeStr_5859 = "_-o1S"
 * @identifier _SafeStr_7975 = "_-U2k"
 * @identifier _SafeStr_9536 = "_-126"
 * @identifier _SafeStr_9615 = "_-323"
 */
