package com.sulake.habbo.roomevents.wired_setup.actiontypes.chests
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules._SafeCls_4486;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.*;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ValueOrVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4288 extends DefaultActionType
   {
      
      private var _transactionMode:RadioGroupPreset;
      
      private var _SafeStr_5081:ValueOrVariableSection;
      
      private var _SafeStr_7630:CheckboxGroupPreset;
      
      private var _SafeStr_7928:NamedNumberInputPreset;
      
      public function _SafeCls_4288()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.INITIATE_TRANSACTION;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_transactionMode.selected,_SafeStr_5081.numberValue,_SafeStr_5081.option,_SafeStr_5081.target,_SafeStr_7630._SafeStr_4547(0).selected ? 1 : 0,_SafeStr_7928.value];
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_5081.finalizeSelection];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc6_:String = param1.variableIds[0];
         var _loc2_:int = param1.getInt(0);
         _transactionMode.selected = _loc2_;
         var _loc4_:int = param1.getInt(1);
         var _loc3_:int = param1.getInt(2);
         var _loc5_:int = param1.getInt(3);
         if(_loc3_ == 0)
         {
            _loc6_ = WiredVariable._SafeStr_4685;
         }
         else
         {
            _loc4_ = 1;
         }
         _SafeStr_5081.init(param1.wiredContext.roomVariablesList,_loc6_,_loc5_,_loc3_,_loc4_);
         _SafeStr_7630._SafeStr_4547(0).selected = param1.getBoolean(4);
         _SafeStr_7928.value = param1.getInt(5);
         onModeChange(_loc2_);
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _transactionMode = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.contract.mode.0}"),new RadioButtonParam(1,"${wiredfurni.params.contract.mode.1}"),new RadioButtonParam(2,"${wiredfurni.params.contract.mode.2}")],onModeChange);
         var _loc5_:SectionPreset = param1.createSection("${wiredfurni.params.contract.mode}",_transactionMode);
         _SafeStr_5081 = param1.createValueOrVariableSection(0,mergedSourceOptions(0),"${wiredfurni.params.contract.multiplier_selection}",1,500);
         _SafeStr_7928 = param1.createNamedNumberInput(new NumberInputParam(300,30,3600),"${wiredfurni.params.contract.timeout.selection}");
         var _loc4_:CheckboxOptionParam = new CheckboxOptionParam("${wiredfurni.params.contract.timeout.desc}");
         _loc4_.extra2 = _SafeStr_7928;
         _SafeStr_7630 = param1.createCheckboxGroup([_loc4_]);
         var _loc6_:SectionPreset = param1.createSection("${wiredfurni.params.contract.timeout}",_SafeStr_7630);
         param3.addElements(_loc5_,_SafeStr_5081,_loc6_);
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_5081.onEditInitialized();
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 == WiredInputSourcePicker.MERGED_SOURCE && param1 == 0)
         {
            return _SafeStr_5081.isSourcePickingDisabled();
         }
         return false;
      }
      
      private function onModeChange(param1:int) : void
      {
         var _loc3_:Boolean = param1 == _SafeCls_4486._SafeStr_8654;
         var _loc2_:Boolean = param1 == _SafeCls_4486._SafeStr_10448;
         _SafeStr_5081.sectionTitle = _loc3_ ? "${wiredfurni.params.contract.multiplier_selection2}" : "${wiredfurni.params.contract.multiplier_selection}";
         _SafeStr_5081.disabled = _loc2_;
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.variables_reference";
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.furni.title.chests";
         }
         return "wiredfurni.params.sources.furni.title.contracts";
      }
      
      override public function mergedSelections() : Array
      {
         return [[2,1]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_5081.target = param2;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_5081.target;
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
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4288 = "_-E1W"
 * @identifier _SafeCls_4486 = "_-e7"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_5081 = "_-VW"
 * @identifier _SafeStr_7630 = "_-sl"
 * @identifier _SafeStr_7928 = "_-72F"
 * @identifier _SafeStr_8654 = "_-514"
 * @identifier _SafeStr_10448 = "_-o1r"
 */
