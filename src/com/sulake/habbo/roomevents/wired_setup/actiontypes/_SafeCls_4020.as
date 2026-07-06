package com.sulake.habbo.roomevents.wired_setup.actiontypes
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
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4020 extends DefaultActionType
   {
      
      private var _SafeStr_7207:NumberInputPreset;
      
      private var _priority:NumberInputPreset;
      
      private var _SafeStr_4778:RadioGroupPreset;
      
      public function _SafeCls_4020()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.GIVE_EFFECT;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7207 = param1.createNumberInput(new NumberInputParam(13,0,10000));
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.give_effect.id}",_SafeStr_7207);
         _priority = param1.createNumberInput(new NumberInputParam(2,0,2));
         var _loc5_:SectionPreset = param1.createSection("${wiredfurni.params.give_effect.priority}",_priority);
         _SafeStr_4778 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.give_effect.type.0}"),new RadioButtonParam(1,"${wiredfurni.params.give_effect.type.1}")],null,2);
         var _loc6_:SectionPreset = param1.createSection("${wiredfurni.params.give_effect.type}",_SafeStr_4778);
         param3.addElements(_loc4_,_loc5_,_loc6_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7207.value = param1.getInt(0);
         _priority.value = param1.getInt(1);
         _SafeStr_4778.selected = param1.getBoolean(2) ? 1 : 0;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7207.value,_priority.value,_SafeStr_4778.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4020 = "_-aE"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_7207 = "_-S1O"
 */
