package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.UsageInfoSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class MoveAsGroup extends DefaultActionType
   {
      
      private static const OFFSET_MIN:int = -64;
      
      private static const _SafeStr_10747:int = 64;
      
      private var _SafeStr_6999:Boolean = true;
      
      private var _SafeStr_7606:NamedNumberInputPreset;
      
      private var _SafeStr_7548:NamedNumberInputPreset;
      
      public function MoveAsGroup()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MOVE_AS_GROUP;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:UsageInfoSection = param1.createUsageInfoSection("${wiredfurni.params.move_as_group.usage_info}");
         _SafeStr_7606 = param1.createNamedNumberInput(new NumberInputParam(0,-64,64),"${wiredfurni.params.place_furni.offsets.x}");
         _SafeStr_7548 = param1.createNamedNumberInput(new NumberInputParam(0,-64,64),"${wiredfurni.params.place_furni.offsets.y}");
         var _loc5_:SimpleListViewPreset = param1.createSimpleListView(true,[_SafeStr_7606,_SafeStr_7548]);
         var _loc6_:SectionPreset = param1.createSection("${wiredfurni.params.place_furni.offsets}",_loc5_);
         param3.addElements(_loc4_,_loc6_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_6999 = param1.getBoolean(0);
         _SafeStr_7606.value = param1.getInt(1);
         _SafeStr_7548.value = param1.getInt(2);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_6999 ? 1 : 0,_SafeStr_7606.value,_SafeStr_7548.value];
      }
      
      override public function mergedSelections() : Array
      {
         return [[1,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_6999 = param2 == WiredInputSourcePicker.USER_SOURCE;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_6999 ? WiredInputSourcePicker.USER_SOURCE : WiredInputSourcePicker._SafeStr_4603;
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.mv.0";
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.target_location";
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_6999 = "_-81q"
 * @identifier _SafeStr_7548 = "_-7o"
 * @identifier _SafeStr_7606 = "_-g1k"
 * @identifier _SafeStr_10747 = "_-X2x"
 */
