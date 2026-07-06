package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4133 extends DefaultActionType
   {
      
      private var _SafeStr_7738:DropdownPreset;
      
      private var _SafeStr_7897:DropdownPreset;
      
      public function _SafeCls_4133()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes._SafeStr_10323;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_7738.selectedId);
         _loc1_.push(_SafeStr_7897.selectedId);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7738.selectedId = param1.getInt(0);
         _SafeStr_7897.selectedId = param1.getInt(1);
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc4_.push(new ExpandableDropdownOption(0,"${wiredfurni.params.click_settings.user.0}"));
         _loc4_.push(new ExpandableDropdownOption(1,"${wiredfurni.params.click_settings.user.1}"));
         _loc4_.push(new ExpandableDropdownOption(2,"${wiredfurni.params.click_settings.user.2}"));
         _SafeStr_7738 = param1.createDropdown(new DropdownParam("${wiredfurni.params.click_settings.user}",_loc4_));
         var _loc5_:SectionPreset = param1.createSection("${wiredfurni.params.click_settings.user}",_SafeStr_7738);
         _loc4_ = new Vector.<ExpandableDropdownOption>();
         _loc4_.push(new ExpandableDropdownOption(0,"${wiredfurni.params.click_settings.furni.0}"));
         _loc4_.push(new ExpandableDropdownOption(1,"${wiredfurni.params.click_settings.furni.1}"));
         _SafeStr_7897 = param1.createDropdown(new DropdownParam("${wiredfurni.params.click_settings.furni}",_loc4_));
         var _loc6_:SectionPreset = param1.createSection("${wiredfurni.params.click_settings.furni}",_SafeStr_7897);
         param3.addElements(_loc5_,_loc6_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4133 = "_-V13"
 * @identifier _SafeStr_7738 = "_-j11"
 * @identifier _SafeStr_7897 = "_-L1D"
 * @identifier _SafeStr_10323 = "_-r1Y"
 */
