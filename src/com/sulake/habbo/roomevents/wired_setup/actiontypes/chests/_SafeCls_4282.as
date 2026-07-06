package com.sulake.habbo.roomevents.wired_setup.actiontypes.chests
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionTypeCodes;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4282 extends _SafeCls_4281
   {
      
      private var _SafeStr_7885:DropdownPreset;
      
      private var _SafeStr_8467:SectionPreset;
      
      public function _SafeCls_4282()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.GIVE_CURRENCY_FROM_CHEST;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = super.readIntParamsFromForm();
         _loc1_.push(_SafeStr_7885.selectedId);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         super.onEditStart(param1);
         var _loc2_:int = int(param1.intParams[5]);
         _SafeStr_7885.selectedId = _loc2_;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:Vector.<ExpandableDropdownOption> = new <ExpandableDropdownOption>[new ExpandableDropdownOption(11,"${wiredfurni.params.earnings_category.11}"),new ExpandableDropdownOption(13,"${wiredfurni.params.earnings_category.13}")];
         _SafeStr_7885 = param1.createDropdown(new DropdownParam("${wiredfurni.params.earnings_category}",_loc4_));
         _SafeStr_8467 = param1.createSection("${wiredfurni.params.earnings_category}",_SafeStr_7885,SectionParam.COLLAPSED);
         super.buildInputs(param1,param2,param3);
      }
      
      override protected function finalizeBuilding(param1:WiredUIBuilder) : void
      {
         super.finalizeBuilding(param1);
         param1.addElements(_SafeStr_8467);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4281 = "_-iJ"
 * @identifier _SafeCls_4282 = "_-E1c"
 * @identifier _SafeStr_7885 = "_-Q1n"
 * @identifier _SafeStr_8467 = "_-T2l"
 */
