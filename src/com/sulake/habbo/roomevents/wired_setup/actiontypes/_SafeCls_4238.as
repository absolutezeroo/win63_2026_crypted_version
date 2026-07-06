package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4238 extends DefaultActionType
   {
      
      private var _SafeStr_7168:RadioGroupPreset;
      
      private var _SafeStr_6998:RadioGroupPreset;
      
      public function _SafeCls_4238()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MOVE_FURNI;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7168.selected = param1.intParams[0];
         _SafeStr_6998.selected = param1.intParams[1];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7168.selected,_SafeStr_6998.selected];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc17_:RadioButtonParam = new RadioButtonParam(0,l("movefurni.0"),null,null,true);
         var _loc6_:RadioButtonParam = new RadioButtonParam(4,null);
         _loc6_.iconAssetName = "move_0";
         var _loc10_:RadioButtonParam = new RadioButtonParam(8,null);
         _loc10_.iconAssetName = "move_1";
         var _loc11_:RadioButtonParam = new RadioButtonParam(5,null);
         _loc11_.iconAssetName = "move_2";
         var _loc13_:RadioButtonParam = new RadioButtonParam(9,null);
         _loc13_.iconAssetName = "move_3";
         var _loc15_:RadioButtonParam = new RadioButtonParam(6,null);
         _loc15_.iconAssetName = "move_4";
         var _loc7_:RadioButtonParam = new RadioButtonParam(10,null);
         _loc7_.iconAssetName = "move_5";
         var _loc8_:RadioButtonParam = new RadioButtonParam(7,null);
         _loc8_.iconAssetName = "move_6";
         var _loc9_:RadioButtonParam = new RadioButtonParam(11,null);
         _loc9_.iconAssetName = "move_7";
         var _loc4_:RadioButtonParam = new RadioButtonParam(2,null);
         _loc4_.iconAssetName = "move_diag";
         var _loc18_:RadioButtonParam = new RadioButtonParam(3,null);
         _loc18_.iconAssetName = "move_vrt";
         var _loc5_:RadioButtonParam = new RadioButtonParam(1,null);
         _loc5_.iconAssetName = "move_rnd";
         _SafeStr_7168 = param1.createRadioGroup([_loc17_,_loc6_,_loc10_,_loc11_,_loc13_,_loc15_,_loc7_,_loc8_,_loc9_,_loc4_,_loc18_,_loc5_],null,4);
         _SafeStr_7168.selected = 0;
         var _loc14_:SectionPreset = param1.createSection(l("movefurni"),_SafeStr_7168);
         var _loc12_:RadioButtonParam = new RadioButtonParam(0,l("rotatefurni.0"));
         var _loc16_:RadioButtonParam = new RadioButtonParam(1,l("rotatefurni.1"));
         _loc16_.iconAssetName = "rotate_cw";
         var _loc20_:RadioButtonParam = new RadioButtonParam(2,l("rotatefurni.2"));
         _loc20_.iconAssetName = "rotate_ccw";
         var _loc19_:RadioButtonParam = new RadioButtonParam(3,l("rotatefurni.3"));
         _SafeStr_6998 = param1.createRadioGroup([_loc12_,_loc16_,_loc20_,_loc19_]);
         _SafeStr_6998.selected = 0;
         var _loc21_:SectionPreset = param1.createSection(l("rotatefurni"),_SafeStr_6998);
         param3.addElements(_loc14_,_loc21_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4238 = "_-Ze"
 * @identifier _SafeStr_6998 = "_-x1e"
 * @identifier _SafeStr_7168 = "_-H2i"
 */
