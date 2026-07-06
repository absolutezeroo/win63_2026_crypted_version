package com.sulake.habbo.roomevents.wired_setup.addons.chests
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.*;
   import com.sulake.habbo.roomevents.wired_setup.addons.AddonCodes;
   import com.sulake.habbo.roomevents.wired_setup.addons.DefaultAddonType;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WindowWrapperPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.UsageWarningSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ValueOrVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4381 extends DefaultAddonType
   {
      
      private var _SafeStr_6924:CheckboxGroupPreset;
      
      private var _SafeStr_7328:RadioGroupPreset;
      
      private var _SafeStr_5460:ValueOrVariableSection;
      
      private var _SafeStr_6528:CheckboxGroupPreset;
      
      private var _SafeStr_6986:RadioGroupPreset;
      
      private var _SafeStr_5398:ValueOrVariableSection;
      
      public function _SafeCls_4381()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes.CUSTOM_CONTRACT;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_6924._SafeStr_4547(0).selected,_SafeStr_7328.selected,_SafeStr_5460.option,_SafeStr_5460.numberValue,_SafeStr_5460.target,_SafeStr_6528._SafeStr_4547(0).selected,_SafeStr_6986.selected,_SafeStr_5398.option,_SafeStr_5398.numberValue,_SafeStr_5398.target];
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_5460.finalizeSelection,_SafeStr_5398.finalizeSelection];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:String = param1.variableIds[0];
         var _loc4_:Boolean = param1.getBoolean(0);
         var _loc13_:int = param1.getInt(1);
         var _loc12_:int = param1.getInt(2);
         var _loc5_:int = param1.getInt(3);
         var _loc11_:int = param1.getInt(4);
         if(_loc4_)
         {
            if(_loc12_ == 0)
            {
               _loc2_ = WiredVariable._SafeStr_4685;
            }
            else
            {
               _loc5_ = 1;
            }
         }
         else
         {
            _loc2_ = WiredVariable._SafeStr_4685;
            _loc5_ = 1;
         }
         _SafeStr_6924._SafeStr_4547(0).selected = _loc4_;
         _SafeStr_7328.selected = _loc13_;
         _SafeStr_5460.init(param1.wiredContext.roomVariablesList,_loc2_,_loc11_,_loc12_,_loc5_);
         var _loc8_:String = param1.variableIds[1];
         var _loc9_:Boolean = param1.getBoolean(5);
         var _loc3_:int = param1.getInt(6);
         var _loc7_:int = param1.getInt(7);
         var _loc10_:int = param1.getInt(8);
         var _loc6_:int = param1.getInt(9);
         if(_loc9_)
         {
            if(_loc7_ == 0)
            {
               _loc8_ = WiredVariable._SafeStr_4685;
            }
            else
            {
               _loc10_ = 1;
            }
         }
         else
         {
            _loc8_ = WiredVariable._SafeStr_4685;
            _loc10_ = 1;
         }
         _SafeStr_6528._SafeStr_4547(0).selected = _loc9_;
         _SafeStr_6986.selected = _loc3_;
         _SafeStr_5398.init(param1.wiredContext.roomVariablesList,_loc8_,_loc6_,_loc7_,_loc10_);
         onPaymentSelectedChanged(0,_loc4_);
         onRewardSelectedChanged(0,_loc9_);
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc8_:UsageWarningSection = param1.createUsageWarningSection("${wiredfurni.params.custom_contract.usage_warning}");
         _SafeStr_7328 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.custom_contract.element_type_selection.0}"),new RadioButtonParam(1,"${wiredfurni.params.custom_contract.element_type_selection.1}")],onPaymentTypeChanged,2);
         var _loc9_:SectionPreset = param1.createSection("${wiredfurni.params.custom_contract.element_type_selection}",_SafeStr_7328);
         _SafeStr_5460 = param1.createValueOrVariableSection(0,mergedSourceOptions(0),"${wiredfurni.params.custom_contract.amount_selection}",1,100000);
         var _loc5_:SimpleListViewPreset = param1.createSimpleListView(true,[_loc9_,param1.createSpacer(param2.sectionSpacing),_SafeStr_5460]);
         _loc5_.spacing = 0;
         var _loc7_:CheckboxOptionParam = new CheckboxOptionParam("${wiredfurni.params.custom_contract.enable_payment}");
         _loc7_.extra2 = _loc5_;
         _SafeStr_6924 = param1.createCheckboxGroup([_loc7_],onPaymentSelectedChanged);
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.custom_contract.payment}",_SafeStr_6924,SectionParam.COLLAPSED);
         _SafeStr_6986 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.custom_contract.element_type_selection.0}"),new RadioButtonParam(1,"${wiredfurni.params.custom_contract.element_type_selection.1}")],onRewardTypeChanged,2);
         var _loc6_:SectionPreset = param1.createSection("${wiredfurni.params.custom_contract.element_type_selection}",_SafeStr_6986);
         _SafeStr_5398 = param1.createValueOrVariableSection(1,mergedSourceOptions(1),"${wiredfurni.params.custom_contract.amount_selection}",1,100000);
         var _loc10_:SimpleListViewPreset = param1.createSimpleListView(true,[_loc6_,param1.createSpacer(param2.sectionSpacing),_SafeStr_5398]);
         _loc10_.spacing = 0;
         var _loc11_:CheckboxOptionParam = new CheckboxOptionParam("${wiredfurni.params.custom_contract.enable_reward}");
         _loc11_.extra2 = _loc10_;
         _SafeStr_6528 = param1.createCheckboxGroup([_loc11_],onRewardSelectedChanged);
         var _loc12_:SectionPreset = param1.createSection("${wiredfurni.params.custom_contract.reward}",_SafeStr_6528,SectionParam.COLLAPSED);
         param3.addElements(_loc8_,_loc4_,_loc12_,new WindowWrapperPreset(roomEvents,param1,param2,param2.createSplitterView(),false));
      }
      
      override public function get widthModifier() : Number
      {
         return 1.2;
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_5460.onEditInitialized();
         _SafeStr_5398.onEditInitialized();
      }
      
      private function onPaymentSelectedChanged(param1:int, param2:Boolean) : void
      {
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker._SafeStr_4603,0);
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,0);
      }
      
      private function onRewardSelectedChanged(param1:int, param2:Boolean) : void
      {
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker._SafeStr_4603,1);
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,1);
      }
      
      private function onPaymentTypeChanged(param1:int) : void
      {
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker._SafeStr_4603,0);
      }
      
      private function onRewardTypeChanged(param1:int) : void
      {
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker._SafeStr_4603,1);
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 == WiredInputSourcePicker.MERGED_SOURCE && param1 == 0)
         {
            return !_SafeStr_6924._SafeStr_4547(0).selected || _SafeStr_5460.isSourcePickingDisabled();
         }
         if(param2 == WiredInputSourcePicker.MERGED_SOURCE && param1 == 1)
         {
            return !_SafeStr_6528._SafeStr_4547(0).selected || _SafeStr_5398.isSourcePickingDisabled();
         }
         if(param2 == WiredInputSourcePicker._SafeStr_4603 && param1 == 0)
         {
            return !_SafeStr_6924._SafeStr_4547(0).selected || _SafeStr_7328.selected != TradeRequirementNode.TYPE_FURNI;
         }
         if(param2 == WiredInputSourcePicker._SafeStr_4603 && param1 == 1)
         {
            return !_SafeStr_6528._SafeStr_4547(0).selected || _SafeStr_6986.selected != TradeRequirementNode.TYPE_FURNI;
         }
         return false;
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.merged.title.variables_reference_payment";
         }
         return "wiredfurni.params.sources.merged.title.variables_reference_reward";
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.furni.title.payment";
         }
         return "wiredfurni.params.sources.furni.title.reward";
      }
      
      override public function mergedSelections() : Array
      {
         return [[2,0],[3,1]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         if(param1 == 0)
         {
            _SafeStr_5460.target = param2;
         }
         else
         {
            _SafeStr_5398.target = param2;
         }
      }
      
      override public function getMergedType(param1:int) : int
      {
         if(param1 == 0)
         {
            return _SafeStr_5460.target;
         }
         return _SafeStr_5398.target;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [VariableExtraSourceTypes.GLOBAL_SOURCE,VariableExtraSourceTypes.CONTEXT_SOURCE];
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4381 = "_-Y5"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_5398 = "_-C1X"
 * @identifier _SafeStr_5460 = "_-dM"
 * @identifier _SafeStr_6528 = "_-61d"
 * @identifier _SafeStr_6924 = "_-y1Z"
 * @identifier _SafeStr_6986 = "_-4a"
 * @identifier _SafeStr_7328 = "_-C1C"
 */
