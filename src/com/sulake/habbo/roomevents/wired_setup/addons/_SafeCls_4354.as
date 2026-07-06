package com.sulake.habbo.roomevents.wired_setup.addons
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ChooseVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.PlaceholderTypeSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariablePlaceholderModeSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4354 extends DefaultAddonType
   {
      
      private var _SafeStr_6038:PlaceholderNameSection;
      
      private var _SafeStr_5259:ChooseVariableSection;
      
      private var _SafeStr_6479:VariablePlaceholderModeSection;
      
      private var _SafeStr_5820:PlaceholderTypeSection;
      
      private var _SafeStr_7007:WiredVariable;
      
      public function _SafeCls_4354()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.hasValue;
      }
      
      public static function prettifiedName(param1:WiredVariable) : String
      {
         if(param1 == null)
         {
            return "";
         }
         return Util.flatVariableName(param1);
      }
      
      override public function get code() : int
      {
         return AddonCodes.VARIABLE_PLACEHOLDER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_6038 = param1.createPlaceholderNameSection(l("texts.placeholder_name"),"$");
         _SafeStr_5259 = param1.createChooseVariableSection(0,mergedSourceOptions(0),variableSelectionFilter,onChangeVariable);
         _SafeStr_6479 = param1.createVariablePlaceholderModeSection(l("texts.variable_display_type"));
         _SafeStr_5820 = param1.createPlaceholderTypeSection();
         param3.addElements(_SafeStr_6038,_SafeStr_5259,_SafeStr_6479,_SafeStr_5820);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc3_:Array = param1.stringParam.split("\t");
         var _loc5_:String = _loc3_[0];
         var _loc4_:String = _loc3_.length > 1 ? _loc3_[1] : "";
         var _loc7_:String = param1.variableIds[0];
         var _loc8_:Boolean = param1.getBoolean(0);
         var _loc2_:int = param1.getInt(1);
         var _loc6_:Boolean = param1.getBoolean(2);
         _SafeStr_6479.isTextMode = _loc6_;
         _SafeStr_6038.placeholderName = _loc5_;
         _SafeStr_5820.isShowMultiple = _loc8_;
         _SafeStr_5820.delimiter = _loc4_;
         _SafeStr_5259.init(param1.wiredContext.roomVariablesList,_loc7_,_loc2_);
         _SafeStr_7007 = _SafeStr_5259.selected;
         onChangeVariable(_SafeStr_5259.selected);
         updateMultipleOptionVisibility();
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_5259.onEditInitialized();
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5820.isShowMultiple ? 1 : 0,_SafeStr_5259.target,_SafeStr_6479.isTextMode ? 1 : 0];
      }
      
      override public function readStringParamFromForm() : String
      {
         if(!_SafeStr_5820.isShowMultiple)
         {
            return _SafeStr_6038.placeholderName;
         }
         return _SafeStr_6038.placeholderName + "\t" + _SafeStr_5820.delimiter;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_5259.finalizeSelection];
      }
      
      private function onChangeVariable(param1:WiredVariable) : void
      {
         var _loc2_:Boolean = param1 == null || !param1.hasTextConnector;
         _SafeStr_6479._SafeStr_4547(1).disabled = _loc2_;
         if(_loc2_)
         {
            _SafeStr_6479.isTextMode = false;
         }
         if(_SafeStr_6038.placeholderName == "" || _SafeStr_7007 != null && prettifiedName(_SafeStr_7007) == _SafeStr_6038.placeholderName)
         {
            _SafeStr_6038.placeholderName = prettifiedName(param1);
         }
         _SafeStr_7007 = param1;
      }
      
      private function updateMultipleOptionVisibility() : void
      {
         var _loc1_:Boolean = _SafeStr_5259.target == VariableExtraSourceTypes.CONTEXT_SOURCE || _SafeStr_5259.target == VariableExtraSourceTypes.GLOBAL_SOURCE;
         _SafeStr_5820._SafeStr_4547(1).disabled = _loc1_;
         if(_loc1_)
         {
            _SafeStr_5820.isShowMultiple = false;
         }
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.variables";
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_5259.target = param2;
         updateMultipleOptionVisibility();
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_5259.target;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [VariableExtraSourceTypes.GLOBAL_SOURCE,VariableExtraSourceTypes.CONTEXT_SOURCE];
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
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
 * @identifier _SafeCls_4354 = "_-KU"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5259 = "_-zV"
 * @identifier _SafeStr_5820 = "_-go"
 * @identifier _SafeStr_6038 = "_-fa"
 * @identifier _SafeStr_6479 = "_-H2s"
 * @identifier _SafeStr_7007 = "_-s1n"
 */
