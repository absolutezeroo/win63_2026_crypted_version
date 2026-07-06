package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_3593 extends DefaultActionType
   {
      
      private var _section1:SectionPreset;
      
      private var _SafeStr_7629:DropdownPreset;
      
      private var _section2:SectionPreset;
      
      private var _SafeStr_8156:TextInputPreset;
      
      public function _SafeCls_3593()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes._SafeStr_10321;
      }
      
      override public function get negativeCode() : int
      {
         return ActionTypeCodes._SafeStr_10425;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_7629.selectedId);
         return _loc1_;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_8156.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7629.selectedId = param1.getInt(0);
         _SafeStr_8156.text = param1.stringParam;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc4_.push(new ExpandableDropdownOption(0,"${wiredfurni.params.write_to_logs.log_level.0}"));
         _loc4_.push(new ExpandableDropdownOption(1,"${wiredfurni.params.write_to_logs.log_level.1}"));
         _loc4_.push(new ExpandableDropdownOption(2,"${wiredfurni.params.write_to_logs.log_level.2}"));
         _loc4_.push(new ExpandableDropdownOption(3,"${wiredfurni.params.write_to_logs.log_level.3}"));
         _SafeStr_7629 = param1.createDropdown(new DropdownParam("${wiredfurni.params.write_to_logs.log_level.title}",_loc4_));
         _section1 = param1.createSection("${wiredfurni.params.write_to_logs.log_level.title}",_SafeStr_7629);
         _SafeStr_8156 = param1.createTextInput(new TextInputParam("",400));
         _section2 = param1.createSection("${wiredfurni.params.write_to_logs.log_message.title}",_SafeStr_8156);
         param3.addElements(_section1,_section2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_3593 = "_-P1k"
 * @identifier _SafeStr_7629 = "_-x7"
 * @identifier _SafeStr_8156 = "_-L1Y"
 * @identifier _SafeStr_10321 = "_-H2"
 * @identifier _SafeStr_10425 = "_-42y"
 */
