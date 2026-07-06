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
   
   public class _SafeCls_4333 extends DefaultActionType
   {
      
      private var _SafeStr_7168:RadioGroupPreset;
      
      private var _SafeStr_6998:RadioGroupPreset;
      
      public function _SafeCls_4333()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MOVE_USER;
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
         var _loc6_:int = 0;
         var _loc4_:RadioButtonParam = null;
         var _loc7_:int = 0;
         var _loc11_:RadioButtonParam = null;
         var _loc13_:RadioButtonParam = new RadioButtonParam(-1,l("movefurni.0"),null,null,true);
         var _loc9_:Array = [_loc13_];
         _loc6_ = 0;
         while(_loc6_ < 8)
         {
            _loc4_ = new RadioButtonParam(_loc6_,null);
            _loc4_.iconAssetName = "move_" + _loc6_;
            _loc9_.push(_loc4_);
            _loc6_++;
         }
         _SafeStr_7168 = param1.createRadioGroup(_loc9_,null,4);
         _SafeStr_7168.selected = -1;
         var _loc10_:SectionPreset = param1.createSection(l("moveuser"),_SafeStr_7168);
         var _loc5_:RadioButtonParam = new RadioButtonParam(-1,l("rotatefurni.0"),null,null,true);
         var _loc8_:Array = [_loc5_];
         _loc7_ = 0;
         while(_loc7_ < 8)
         {
            _loc11_ = new RadioButtonParam(_loc7_,null);
            _loc11_.iconAssetName = "move_" + _loc7_;
            _loc8_.push(_loc11_);
            _loc7_++;
         }
         var _loc12_:RadioButtonParam = new RadioButtonParam(9,null);
         _loc12_.iconAssetName = "rotate_cw";
         _loc8_.push(_loc12_);
         var _loc14_:RadioButtonParam = new RadioButtonParam(10,null);
         _loc14_.iconAssetName = "rotate_ccw";
         _loc8_.push(_loc14_);
         _SafeStr_6998 = param1.createRadioGroup(_loc8_,null,4);
         _SafeStr_6998.selected = -1;
         var _loc15_:SectionPreset = param1.createSection(l("rotateuser"),_SafeStr_6998);
         param3.addElements(_loc10_,_loc15_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4333 = "_-X24"
 * @identifier _SafeStr_6998 = "_-x1e"
 * @identifier _SafeStr_7168 = "_-H2i"
 */
