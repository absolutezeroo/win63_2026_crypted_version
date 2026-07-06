package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4268 extends DefaultActionType
   {
      
      private var _SafeStr_7257:RadioGroupPreset;
      
      private var _SafeStr_6978:RadioGroupPreset;
      
      private var _blockOnCollide:CheckboxGroupPreset;
      
      public function _SafeCls_4268()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MOVE_TO_DIRECTION;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7257.selected = param1.intParams[0];
         _SafeStr_6978.selected = param1.intParams[1];
         _blockOnCollide._SafeStr_4547(0).selected = param1.intParams[2] != 0;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7257.selected,_SafeStr_6978.selected,_blockOnCollide._SafeStr_4547(0).selected ? 1 : 0];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc5_:int = 0;
         var _loc11_:RadioButtonParam = null;
         var _loc8_:int = 0;
         var _loc12_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < 8)
         {
            _loc11_ = new RadioButtonParam(_loc5_,null);
            _loc11_.iconAssetName = "move_" + _loc5_;
            _loc12_.push(_loc11_);
            _loc5_++;
         }
         _SafeStr_7257 = param1.createRadioGroup(_loc12_,null,4);
         _SafeStr_7257.selected = 0;
         var _loc6_:SectionPreset = param1.createSection(l("startdir"),_SafeStr_7257);
         var _loc7_:Array = [];
         _loc8_ = 0;
         while(_loc8_ <= 6)
         {
            _loc7_.push(new RadioButtonParam(_loc8_,l("turn." + _loc8_)));
            _loc8_++;
         }
         _SafeStr_6978 = param1.createRadioGroup(_loc7_);
         _SafeStr_6978.selected = 0;
         var _loc9_:SectionPreset = param1.createSection(l("turn"),_SafeStr_6978);
         var _loc4_:CheckboxOptionParam = new CheckboxOptionParam(l("user_collide.0"),0);
         _blockOnCollide = param1.createCheckboxGroup([_loc4_]);
         var _loc10_:SectionPreset = param1.createSection(l("user_collide"),_blockOnCollide);
         param3.addElements(_loc6_,_loc9_,_loc10_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4268 = "_-BV"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_6978 = "_-916"
 * @identifier _SafeStr_7257 = "_-i1p"
 */
