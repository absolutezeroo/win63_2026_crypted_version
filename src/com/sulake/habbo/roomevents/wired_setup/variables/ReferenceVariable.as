package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_3851.SharedVariable;
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_2576.SharedVariableList;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.utils.Dictionary;
   
   public class ReferenceVariable extends _SafeCls_4097
   {
      
      private var _variableName:VariableNameSection;
      
      private var _roomDropdown:DropdownPreset;
      
      private var _variableDropdown:DropdownPreset;
      
      private var _SafeStr_6971:CheckboxGroupPreset;
      
      private var _SafeStr_7007:WiredVariable;
      
      private var _rooms:Vector.<Object>;
      
      private var _SafeStr_5902:Dictionary;
      
      private var _SafeStr_7419:Vector.<String>;
      
      private var _SafeStr_7626:Vector.<WiredVariable>;
      
      private var _SafeStr_5829:int = -1;
      
      private var _SafeStr_5267:Boolean = false;
      
      public function ReferenceVariable()
      {
         super();
      }
      
      override public function get code() : int
      {
         return VariableCodes.REFERENCE_VARIABLE;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         if(_SafeStr_7419 == null)
         {
            return [WiredVariable._SafeStr_4685];
         }
         var _loc1_:int = _variableDropdown.selectedId;
         if(_loc1_ < 0 || _loc1_ >= _SafeStr_7419.length)
         {
            return [WiredVariable._SafeStr_4685];
         }
         return [_SafeStr_7419[_loc1_]];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_6971._SafeStr_4547(0).selected ? 1 : 0);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         super.onEditStart(param1);
         var _loc4_:String = param1.variableIds != null && param1.variableIds.length > 0 ? param1.variableIds[0] : WiredVariable._SafeStr_4685;
         var _loc3_:Boolean = param1.intParams[0] != 0;
         _SafeStr_6971._SafeStr_4547(0).selected = _loc3_;
         _SafeStr_5267 = false;
         var _loc2_:SharedVariableList = param1.wiredContext.referenceVariablesList;
         initRooms(_loc4_,_loc2_);
         refreshVariables(_loc4_);
         _SafeStr_7007 = findVariableById(_loc4_);
         initialVariableName = param1.stringParam;
         _SafeStr_5267 = true;
         setEditable(_loc2_ != null);
      }
      
      override public function readStringParamFromForm() : String
      {
         return _variableName.variableName;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _variableName = param1.createVariableNameSection();
         _roomDropdown = param1.createDropdown(new DropdownParam(l("variables.room_selection.tooltip"),null,onRoomSelected));
         var _loc5_:SectionPreset = param1.createSection(l("variables.room_selection"),_roomDropdown);
         _variableDropdown = param1.createDropdown(new DropdownParam(l("variables.variable_selection.tooltip"),null,onVariableSelected));
         var _loc6_:SectionPreset = param1.createSection(l("variables.variable_ref_selection"),_variableDropdown);
         _SafeStr_6971 = param1.createCheckboxGroup([new CheckboxOptionParam(l("variables.settings.read_only"))]);
         var _loc4_:SectionPreset = param1.createSection(l("variables.settings"),_SafeStr_6971);
         param3.addElements(_variableName,_loc5_,_loc6_,_loc4_);
      }
      
      private function setEditable(param1:Boolean) : void
      {
         _variableName.disabled = !param1;
         _roomDropdown.disabled = !param1;
         _variableDropdown.disabled = !param1;
         _SafeStr_6971.disabled = !param1;
      }
      
      private function initRooms(param1:String, param2:SharedVariableList) : void
      {
         var room:Object;
         var sharedVariable:SharedVariable;
         var roomOptions:Vector.<ExpandableDropdownOption>;
         var i:int;
         var variableId:String = param1;
         var context:SharedVariableList = param2;
         _SafeStr_5902 = new Dictionary();
         _rooms = new Vector.<Object>();
         var selectedRoom:Object = null;
         var roomMap:Dictionary = new Dictionary();
         _SafeStr_5829 = -1;
         if(context != null)
         {
            for each(sharedVariable in context.sharedVariables)
            {
               if(!(sharedVariable.roomId in roomMap))
               {
                  room = {
                     "id":sharedVariable.roomId,
                     "name":sharedVariable.roomName
                  };
                  roomMap[sharedVariable.roomId] = room;
                  _rooms.push(room);
               }
               else
               {
                  room = roomMap[sharedVariable.roomId];
               }
               if(!(sharedVariable.roomId in _SafeStr_5902))
               {
                  _SafeStr_5902[sharedVariable.roomId] = new Vector.<WiredVariable>();
               }
               _SafeStr_5902[sharedVariable.roomId].push(sharedVariable.wiredVariable);
               if(sharedVariable.wiredVariable.variableId == variableId)
               {
                  selectedRoom = room;
               }
            }
            _rooms.sort(function(param1:Object, param2:Object):int
            {
               return param1.name.localeCompare(param2.name);
            });
         }
         if(selectedRoom != null)
         {
            _SafeStr_5829 = selectedRoom.id;
         }
         roomOptions = new Vector.<ExpandableDropdownOption>();
         i = 0;
         while(i < _rooms.length)
         {
            room = _rooms[i];
            roomOptions.push(new ExpandableDropdownOption(room.id,room.name));
            i += 1;
         }
         _roomDropdown.reinit(roomOptions,_SafeStr_5829);
      }
      
      private function refreshVariables(param1:String) : void
      {
         var _loc2_:* = undefined;
         var _loc5_:int = 0;
         _SafeStr_7419 = new Vector.<String>();
         _SafeStr_7626 = new Vector.<WiredVariable>();
         var _loc3_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         var _loc6_:int = -1;
         if(_SafeStr_5829 in _SafeStr_5902)
         {
            _loc2_ = _SafeStr_5902[_SafeStr_5829];
            _loc5_ = 0;
            for each(var _loc4_ in _loc2_)
            {
               _loc3_.push(new ExpandableDropdownOption(_loc5_,_loc4_.variableName));
               _SafeStr_7419.push(_loc4_.variableId);
               _SafeStr_7626.push(_loc4_);
               if(_loc4_.variableId == param1)
               {
                  _loc6_ = _loc5_;
               }
               _loc5_++;
            }
         }
         _variableDropdown.reinit(_loc3_,_loc6_);
      }
      
      private function onRoomSelected(param1:ExpandableDropdownOption) : void
      {
         if(!_SafeStr_5267 || param1 == null)
         {
            return;
         }
         if(_SafeStr_5829 == param1.id)
         {
            return;
         }
         _SafeStr_5829 = param1.id;
         refreshVariables(WiredVariable._SafeStr_4685);
         onVariableSelected(null);
      }
      
      private function onVariableSelected(param1:ExpandableDropdownOption) : void
      {
         if(!_SafeStr_5267)
         {
            return;
         }
         var _loc3_:int = param1?.id;
         var _loc2_:WiredVariable = _loc3_ >= 0 && _loc3_ < _SafeStr_7626.length ? _SafeStr_7626[_loc3_] : null;
         if(_variableName.variableName.length == 0 || _SafeStr_7007 != null && _SafeStr_7007.variableName == _variableName.variableName)
         {
            _variableName.variableName = _loc2_?.variableName;
         }
         _SafeStr_7007 = _loc2_;
      }
      
      private function findVariableById(param1:String) : WiredVariable
      {
         if(_SafeStr_5902 == null)
         {
            return null;
         }
         for each(var _loc3_ in _SafeStr_5902)
         {
            for each(var _loc2_ in _loc3_)
            {
               if(_loc2_.variableId == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      override protected function get variableNameSection() : VariableNameSection
      {
         return _variableName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4097 = "_-R1N"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5829 = "_-J2r"
 * @identifier _SafeStr_5902 = "_-M25"
 * @identifier _SafeStr_6971 = "_-924"
 * @identifier _SafeStr_7007 = "_-s1n"
 * @identifier _SafeStr_7419 = "_-810"
 * @identifier _SafeStr_7626 = "_-W1v"
 */
