package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TriggerOnce extends DefaultTriggerConf
   {
      
      private var _SafeStr_5849:SliderSection;
      
      public function TriggerOnce()
      {
         super();
      }
      
      public static function getSecsFromPulses(param1:int) : String
      {
         var _loc2_:int = Math.floor(param1 / 2);
         if(param1 % 2 == 0)
         {
            return "" + _loc2_;
         }
         return _loc2_ + ".5";
      }
      
      override public function get code() : int
      {
         return TriggerConfCodes.TRIGGER_ONCE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_5849 = param1.createSliderSection("wiredfurni.params.settime2","",SliderSection.CONVERTER_PULSES,1,1200,1);
         param3.addElements(_SafeStr_5849);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_5849.value = param1.getInt(0);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5849.value];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_5849 = "_-111"
 */
