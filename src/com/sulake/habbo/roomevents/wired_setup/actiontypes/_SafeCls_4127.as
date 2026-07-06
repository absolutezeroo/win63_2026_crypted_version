package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.ButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4127 extends _SafeCls_4126
   {
      
      private static const DEFAULT_CODES:Array = [0,2,5,7,8,9,10,27,1126,1127,1128];
      
      private var _SafeStr_8016:CheckboxGroupPreset;
      
      private var _botName:TextInputPreset;
      
      private var _handItemDropdown:DropdownPreset;
      
      private var _SafeStr_8793:ButtonPreset;
      
      private var _SafeStr_5343:Vector.<ExpandableDropdownOption>;
      
      public function _SafeCls_4127()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.BOT_GIVE_HAND_ITEM;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_8016._SafeStr_4547(0).selected ? _botName.text : "";
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:int = _handItemDropdown.selectedId;
         return [_loc1_ == -1 ? 0 : _loc1_];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:Boolean = param1.stringParam != "";
         _botName.text = param1.stringParam;
         _SafeStr_8016._SafeStr_4547(0).selected = _loc2_;
         _botName.window.visible = _loc2_;
         setSelectedHandItemByCode(param1.intParams[0]);
      }
      
      private function setSelectedHandItemByCode(param1:int) : void
      {
         ensureOptionExists(param1);
         _handItemDropdown.selectedId = param1;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8016 = param1.createCheckboxGroup([new CheckboxOptionParam(l("bot.usage"))],onBotUsageChange);
         _botName = param1.createTextInput(new TextInputParam("",32,null,-1,null,true,loc("wiredfurni.tooltip.bot.name")));
         var _loc4_:SimpleListViewPreset = param1.createSimpleListView(true,[_SafeStr_8016,_botName]);
         var _loc5_:SectionPreset = param1.createSection(l("bot.name"),_loc4_);
         _SafeStr_5343 = createOptions(DEFAULT_CODES);
         _handItemDropdown = param1.createDropdown(new DropdownParam(loc("wiredfurni.tooltip.bot.handitem"),_SafeStr_5343));
         _SafeStr_8793 = param1.createButton(l("capture.handitem"),captureHanditem);
         var _loc6_:SectionPreset = param1.createSection(l("handitem"),param1.createSimpleListView(true,[_handItemDropdown,_SafeStr_8793]));
         param3.addElements(_loc5_,_loc6_);
      }
      
      private function onBotUsageChange(param1:int, param2:Boolean) : void
      {
         if(param1 != 0)
         {
            return;
         }
         _botName.window.visible = param2;
      }
      
      private function createOptions(param1:Array) : Vector.<ExpandableDropdownOption>
      {
         var _loc3_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         for each(var _loc2_ in param1)
         {
            _loc3_.push(new ExpandableDropdownOption(_loc2_,"${handitem" + _loc2_ + "}"));
         }
         return _loc3_;
      }
      
      private function ensureOptionExists(param1:int) : void
      {
         var _loc4_:int = 0;
         if(param1 < 0)
         {
            return;
         }
         var _loc3_:Boolean = false;
         for each(var _loc2_ in _SafeStr_5343)
         {
            if(_loc2_.id == param1)
            {
               _loc3_ = true;
               break;
            }
         }
         if(!_loc3_)
         {
            _SafeStr_5343.push(new ExpandableDropdownOption(param1,"${handitem" + param1 + "}"));
         }
         var _loc5_:int = -1;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_5343.length)
         {
            if(_SafeStr_5343[_loc4_].id == param1)
            {
               _loc5_ = _loc4_;
            }
            _loc4_++;
         }
         _handItemDropdown.reinit(_SafeStr_5343,_loc5_);
      }
      
      private function captureHanditem() : void
      {
         var _loc1_:int = roomEvents.roomEngine.getRoomObject(roomEvents.roomSession.roomId,roomEvents.roomSession.ownUserRoomId,100).getModel().getNumber("figure_carry_object");
         setSelectedHandItemByCode(_loc1_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4126 = "_-i1m"
 * @identifier _SafeCls_4127 = "_-QV"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_8016 = "_-Z2W"
 * @identifier _SafeStr_8793 = "_-62b"
 */
