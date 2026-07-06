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
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariablePlaceholderModeSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4011 extends DefaultAddonType
   {
      
      private var _SafeStr_6038:PlaceholderNameSection;
      
      private var _SafeStr_5259:ChooseVariableSection;
      
      private var _SafeStr_6479:VariablePlaceholderModeSection;
      
      private var _SafeStr_7007:WiredVariable;
      
      public function _SafeCls_4011()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.hasValue && param1.canCreateAndDelete && param1.canWriteValue;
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
         return AddonCodes.VARIABLE_CAPTURER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_6038 = param1.createPlaceholderNameSection(l("texts.capturer_name"),"#");
         _SafeStr_5259 = param1.createChooseVariableSection(0,null,variableSelectionFilter,onChangeVariable);
         _SafeStr_6479 = param1.createVariablePlaceholderModeSection(l("texts.variable_input_type"));
         param3.addElements(_SafeStr_6038,_SafeStr_5259,_SafeStr_6479);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:Array = param1.stringParam.split("\t");
         var _loc3_:String = _loc2_[0];
         var _loc5_:String = param1.variableIds[0];
         var _loc4_:Boolean = param1.getBoolean(0);
         _SafeStr_6479.isTextMode = _loc4_;
         _SafeStr_6038.placeholderName = _loc3_;
         _SafeStr_5259.init(param1.wiredContext.roomVariablesList,_loc5_,VariableExtraSourceTypes.CONTEXT_SOURCE);
         _SafeStr_7007 = _SafeStr_5259.selected;
         onChangeVariable(_SafeStr_5259.selected);
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_5259.onEditInitialized();
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_6479.isTextMode ? 1 : 0];
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_6038.placeholderName;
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4011 = "_-rG"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5259 = "_-zV"
 * @identifier _SafeStr_6038 = "_-fa"
 * @identifier _SafeStr_6479 = "_-H2s"
 * @identifier _SafeStr_7007 = "_-s1n"
 */
