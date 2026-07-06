package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import _SafePkg_1731._SafeCls_3623;
   import _SafePkg_1731._SafeCls_1876;
   import _SafePkg_1789._SafeCls_3175;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4103 extends DefaultConditionType
   {
      
      private static var REQUEST_TIMEOUT:int = 5;
      
      private var _SafeStr_7036:Array;
      
      private var _SafeStr_4935:int = -1;
      
      private var _SafeStr_9417:Number = 0;
      
      private var _SafeStr_7031:RadioGroupPreset;
      
      private var _groupDropdown:DropdownPreset;
      
      public function _SafeCls_4103()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.ACTOR_IS_GROUP_MEMBER;
      }
      
      override public function get negativeCode() : int
      {
         return ConditionCodes.NOT_ACTOR_IS_GROUP_MEMBER;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _groupDropdown = param1.createDropdown(new DropdownParam(loc("wiredfurni.tooltip.group"),new Vector.<ExpandableDropdownOption>()));
         _SafeStr_7031 = param1.createRadioGroup([new RadioButtonParam(0,l("grouptype.0")),new RadioButtonParam(1,l("grouptype.1"),null,_groupDropdown)]);
         var _loc4_:SectionPreset = param1.createSection(l("groupselection"),_SafeStr_7031);
         param3.addElements(_loc4_);
      }
      
      override public function readStringParamFromForm() : String
      {
         if(_SafeStr_7031.selected != 1)
         {
            return "";
         }
         var _loc1_:ExpandableDropdownOption = _groupDropdown.selected;
         if(_loc1_ == null)
         {
            return "";
         }
         return _loc1_.id.toString();
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_4935 = param1.stringParam == "" ? -1 : int(param1.stringParam);
         initGuilds(_SafeStr_7036 == null ? [] : _SafeStr_7036);
         maybeGetGuildMemberships();
         if(param1.stringParam != "")
         {
            _SafeStr_7031.selected = 1;
         }
         else
         {
            _SafeStr_7031.selected = 0;
         }
      }
      
      private function maybeGetGuildMemberships() : void
      {
         var _loc1_:Number = new Date().time;
         if(_loc1_ > _SafeStr_9417 + 1000 * REQUEST_TIMEOUT)
         {
            _SafeStr_9417 = _loc1_;
            roomEvents.send(new _SafeCls_3175());
         }
      }
      
      private function initGuilds(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_3623 = null;
         var _loc3_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _SafeStr_7036 = param1;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_7036.length)
         {
            _loc2_ = _SafeStr_7036[_loc4_];
            _loc3_.push(new ExpandableDropdownOption(_loc2_.groupId,_loc2_.groupName));
            _loc4_++;
         }
         _groupDropdown.reinit(_loc3_,_SafeStr_4935);
      }
      
      override public function onGuildMemberships(param1:_SafeCls_1876) : void
      {
         initGuilds(param1.guilds);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1876 = "_-x5"
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_3175 = "_-D1X"
 * @identifier _SafeCls_3623 = "_-Q17"
 * @identifier _SafeCls_4103 = "_-P1N"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4935 = "_-02Z"
 * @identifier _SafeStr_7031 = "_-O1k"
 * @identifier _SafeStr_7036 = "_-zN"
 * @identifier _SafeStr_9417 = "_-l1R"
 */
