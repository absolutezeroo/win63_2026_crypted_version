package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4084 extends DefaultAddonType
   {
      
      private var _SafeStr_5343:CheckboxGroupPreset;
      
      public function _SafeCls_4084()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes._SafeStr_10348;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_5343 = param1.createCheckboxGroup([new CheckboxOptionParam(l("movephysics.keep_altitude"),0),new CheckboxOptionParam(l("movephysics.move_through_furni"),1),new CheckboxOptionParam(l("movephysics.move_through_users"),2),new CheckboxOptionParam(l("movephysics.block_by_furni"),3)]);
         var _loc4_:SectionPreset = param1.createSection(l("select_options"),_SafeStr_5343);
         param3.addElements(_loc4_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_5343._SafeStr_4547(0).selected = param1.getBoolean(0);
         _SafeStr_5343._SafeStr_4547(1).selected = param1.getBoolean(1);
         _SafeStr_5343._SafeStr_4547(2).selected = param1.getBoolean(2);
         _SafeStr_5343._SafeStr_4547(3).selected = param1.getBoolean(3);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5343._SafeStr_4547(0).selected ? 1 : 0,_SafeStr_5343._SafeStr_4547(1).selected ? 1 : 0,_SafeStr_5343._SafeStr_4547(2).selected ? 1 : 0,_SafeStr_5343._SafeStr_4547(3).selected ? 1 : 0];
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.physics." + param1;
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title.physics." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4084 = "_-X1M"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_10348 = "_-m14"
 */
