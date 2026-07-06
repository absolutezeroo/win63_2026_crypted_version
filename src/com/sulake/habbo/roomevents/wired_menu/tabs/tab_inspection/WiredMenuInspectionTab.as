package com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_2576.VariableList;
   import _SafePkg_2538.WiredObjectInspectionData;
   import _SafePkg_2538._SafeCls_3452;
   import _SafePkg_2538._SafeCls_2847;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3097;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3855;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_4262;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.common.VariableTypePicker;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview.VariableHoldersHighlighter;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class WiredMenuInspectionTab extends WiredMenuDefaultTab implements _SafeCls_64
   {
      
      private static var POLL_VARIABLES_MS:uint = 500;
      
      private static var STATE_NOTHING:int = 0;
      
      private static var STATE_FETCHING_HOLDING_VARIABLES:int = 1;
      
      private static var STATE_AWAITING_VARIABLES:int = 2;
      
      private static var STATE_DISPLAYING:int = 3;
      
      public static var VARIABLES_COLUMN_VARIABLE:String = "variable";
      
      public static var VARIABLES_COLUMN_VALUE:String = "value";
      
      private var _SafeStr_5103:TableView;
      
      private var _SafeStr_4965:VariableTypePicker;
      
      private var _SafeStr_5561:VariableHolderPreviewer;
      
      private var _SafeStr_4597:int = STATE_NOTHING;
      
      private var _SafeStr_8981:int = 0;
      
      private var _SafeStr_6056:Dictionary = new Dictionary();
      
      private var _SafeStr_4556:WiredObjectInspectionData = null;
      
      private var _SafeStr_9102:int = -1;
      
      private var _SafeStr_10113:int = 0;
      
      private var _highlightingForFurni:int = -1;
      
      private var _highlighter:VariableHoldersHighlighter;
      
      private var _SafeStr_7349:int = -1;
      
      private var _SafeStr_6148:NewVariablePicker;
      
      public function WiredMenuInspectionTab(param1:WiredMenuController, param2:_SafeCls_1828)
      {
         super(param1,param2);
         _highlighter = new VariableHoldersHighlighter(param1.roomEvents);
         _SafeStr_5103 = new TableView(param1.windowManager,variableValuesTableContainer);
         _SafeStr_4965 = new VariableTypePicker(typePickerContainer,onSelectVariableType);
         _SafeStr_5561 = new VariableHolderPreviewer(previewContainer,param1);
         createVariableValuesTable();
         createCreateVariableBubble();
         updateTableUI();
         updatePreviewUI();
         addMessageEvent(new _SafeCls_3452(onWiredVariablesForObject));
         addMessageEvent(new _SafeCls_2847(onWiredMenuError));
         highlightWiredButton.addEventListener("WME_CLICK",onHighlightWiredsClicked);
         deleteVariableButton.addEventListener("WME_CLICK",onDeleteVariableClicked);
         addVariableButton.addEventListener("WME_CLICK",onAddVariableClicked);
         createVariableButton.addEventListener("WME_CLICK",onCreateVariableClicked);
         param2.procedure = windowProcedure;
      }
      
      private function createVariableValuesTable() : void
      {
         var _loc1_:Array = [new TableColumn(VARIABLES_COLUMN_VARIABLE,loc("wiredmenu.inspection.variables.variable"),0.65,"left"),new TableColumn(VARIABLES_COLUMN_VALUE,loc("wiredmenu.inspection.variables.value"),0.35,"right")];
         _SafeStr_5103.initialize(Vector.<TableColumn>(_loc1_));
         _SafeStr_5103.onCellEditCallback = onCellEdit;
         _SafeStr_5103.onRowSelectedCallback = onRowSelected;
      }
      
      private function createCreateVariableBubble() : void
      {
         var _loc1_:HabboUserDefinedRoomEvents = controller.roomEvents;
         var _loc3_:PresetManager = _loc1_.wiredCtrl.presetManager;
         var _loc2_:_SafeCls_1828 = _loc3_.createLayout("search_tree_dropdown") as _SafeCls_1828;
         variablePickerContainer.addChild(_loc2_);
         _SafeStr_6148 = new NewVariablePicker(controller.roomEvents,_loc2_,variableFilter,onChangeCreateVariable);
         _SafeStr_6148.width = variablePickerContainer.width;
         createVariableBubble.visible = false;
      }
      
      private function onChangeCreateVariable(param1:WiredVariable) : void
      {
         Util.disableSection(valueSettingContainer,param1 != null && !param1.hasValue);
         Util.disableSection(createVariableButton,param1 == null);
      }
      
      private function variableFilter(param1:WiredVariable) : Boolean
      {
         return param1.canCreateAndDelete && (_SafeStr_4556 == null || !_SafeStr_4556.variableValues.hasKey(param1.variableId));
      }
      
      override public function startViewing() : void
      {
         super.startViewing();
         maybePollNewVariables(false);
      }
      
      private function maybePollNewVariables(param1:Boolean = true) : void
      {
         if(_SafeStr_4597 == STATE_DISPLAYING)
         {
            if(!param1)
            {
               _SafeStr_4597 = STATE_FETCHING_HOLDING_VARIABLES;
               updateLoadingState();
            }
            requestVariablesForObject(_SafeStr_4556.type,getObjectIdForType());
         }
      }
      
      private function getObjectIdForType() : int
      {
         if(_SafeStr_4556.type == WiredInputSourcePicker.USER_SOURCE)
         {
            return _SafeStr_4556.userIndex;
         }
         if(_SafeStr_4556.type == WiredInputSourcePicker._SafeStr_4603)
         {
            return _SafeStr_4556.objectId;
         }
         return 0;
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_4597 == STATE_NOTHING || _SafeStr_4597 == STATE_DISPLAYING;
      }
      
      private function clearDataAndState() : void
      {
         _SafeStr_4597 = STATE_NOTHING;
         var _loc1_:WiredObjectInspectionData = _SafeStr_4556;
         _SafeStr_4556 = null;
         onDataChanged(_loc1_,null);
         updateTableUI();
      }
      
      private function onCellEdit(param1:ITableObject, param2:String, param3:String) : void
      {
         if(param2 != VARIABLES_COLUMN_VALUE)
         {
            return;
         }
         var _loc5_:VariableValueTableObject = param1 as VariableValueTableObject;
         var _loc4_:WiredVariable = _loc5_.variable;
         if(!controller.hasWritePermission || !_loc4_.hasValue || !_loc4_.canWriteValue)
         {
            return;
         }
         var _loc6_:int = Util.getIntFromString(param3,-2147483648,true);
         if(_loc6_ != -2147483648)
         {
            controller.send(new _SafeCls_3855(_loc4_.variableTarget,getObjectIdForType(),_loc4_.variableId,_loc6_,0));
         }
      }
      
      private function onAddVariableClicked(param1:WindowMouseEvent) : void
      {
         if(createVariableBubble.visible)
         {
            createVariableBubble.visible = false;
         }
         else
         {
            controller.roomEvents.variablesSynchronizer.getAllVariables(initializeCreateVariableBubble,true);
         }
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK" && Boolean(createVariableBubble.visible))
         {
            if(param2.name != "add_var_btn" && !createVariableBubble.windowIsChild(param2))
            {
               createVariableBubble.visible = false;
            }
         }
      }
      
      private function initializeCreateVariableBubble(param1:Vector.<WiredVariable>) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(_loc2_);
         }
         _SafeStr_6148.init(new VariableList(_loc3_),"",_SafeStr_4965.selectedType);
         Util.disableSection(createVariableButton,true);
         createVariableBubble.visible = true;
      }
      
      private function onDeleteVariableClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4556 == null)
         {
            return;
         }
         var _loc3_:VariableValueTableObject = _SafeStr_5103.selected as VariableValueTableObject;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:WiredVariable = _loc3_.variable;
         if(!controller.hasWritePermission || !_loc2_.canCreateAndDelete)
         {
            return;
         }
         _SafeStr_7349 = _SafeStr_5103.getIndexOfObject(_loc3_);
         controller.send(new _SafeCls_3855(_loc2_.variableTarget,getObjectIdForType(),_loc2_.variableId,0,2));
      }
      
      private function onCreateVariableClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4556 == null)
         {
            return;
         }
         var _loc2_:WiredVariable = _SafeStr_6148.selected;
         _SafeStr_6148.finalize();
         var _loc3_:int = 0;
         if(_loc2_.hasValue)
         {
            _loc3_ = int(valueInput.text);
         }
         controller.send(new _SafeCls_3855(_loc2_.variableTarget,getObjectIdForType(),_loc2_.variableId,_loc3_,1));
         createVariableBubble.visible = false;
         valueInput.text = "0";
      }
      
      private function onWiredVariablesForObject(param1:_SafeCls_3452) : void
      {
         if(_SafeStr_4597 != STATE_FETCHING_HOLDING_VARIABLES && _SafeStr_4597 != STATE_DISPLAYING)
         {
            return;
         }
         var _loc3_:WiredObjectInspectionData = param1.getParser().data;
         if(_loc3_.type != _SafeStr_4965.selectedType)
         {
            return;
         }
         var _loc2_:WiredObjectInspectionData = _SafeStr_4556;
         _SafeStr_4556 = _loc3_;
         onDataChanged(_loc2_,_SafeStr_4556);
         _SafeStr_4597 = STATE_AWAITING_VARIABLES;
         if(!controller.variablesSynchronizer.getAllVariables(onAllVariables,!allVariablesAvailable))
         {
            updateLoadingState();
         }
      }
      
      private function onWiredMenuError(param1:_SafeCls_2847) : void
      {
         var _loc2_:_SafeCls_4262 = param1.getParser();
         if(_loc2_.errorCode == _SafeCls_4262._SafeStr_10452)
         {
            if(_SafeStr_4597 != STATE_DISPLAYING)
            {
               clearDataAndState();
               updatePreviewUI();
               updateLoadingState();
            }
         }
      }
      
      private function get allVariablesAvailable() : Boolean
      {
         for each(var _loc1_ in _SafeStr_4556.variableValues.getKeys())
         {
            if(!(_loc1_ in _SafeStr_6056))
            {
               return false;
            }
         }
         return true;
      }
      
      private function updatePreviewUI() : void
      {
         var _loc1_:Boolean = _SafeStr_4965.selectedType == VariableExtraSourceTypes.GLOBAL_SOURCE;
         Util.disableSection(pinContainer,_loc1_);
         var _loc2_:Boolean = _SafeStr_4965.selectedType == WiredInputSourcePicker._SafeStr_4603;
         var _loc3_:Boolean = _SafeStr_4965.selectedType == WiredInputSourcePicker.USER_SOURCE;
         Util.disableSection(highlightWiredButton,_SafeStr_4556 == null || _SafeStr_4556.type != WiredInputSourcePicker._SafeStr_4603 || _SafeStr_4556.configuredInWireds == null || _SafeStr_4556.configuredInWireds.length == 0);
         highlightWiredButton.visible = _loc2_;
         if(_loc1_)
         {
            _SafeStr_5561.setGlobalPlaceholder();
            return;
         }
         if(!_loc2_ && !_loc3_)
         {
            _SafeStr_5561.clearPreviewer();
            return;
         }
         if(_SafeStr_4597 == STATE_NOTHING)
         {
            if(_loc2_)
            {
               _SafeStr_5561.setFurniInstructions();
            }
            else if(_loc3_)
            {
               _SafeStr_5561.setUserInstructions();
            }
         }
         else if(_SafeStr_4597 == STATE_DISPLAYING)
         {
            if(_loc2_)
            {
               _SafeStr_5561.setFurniByObjectId(_SafeStr_4556.objectId);
            }
            else if(_loc3_)
            {
               _SafeStr_5561.setPreviewByUserIndex(_SafeStr_4556.userIndex);
            }
         }
      }
      
      private function onHighlightWiredsClicked(param1:WindowMouseEvent) : void
      {
         _highlighter.clear();
         if(_highlightingForFurni == -1 && _SafeStr_4556 != null && _SafeStr_4556.configuredInWireds != null && _SafeStr_4556.configuredInWireds.length > 0)
         {
            for each(var _loc2_ in _SafeStr_4556.configuredInWireds)
            {
               _highlighter.highlightObject(_loc2_,null);
            }
            _highlightingForFurni = _SafeStr_4556.objectId;
         }
         else
         {
            _highlightingForFurni = -1;
         }
      }
      
      private function onDataChanged(param1:WiredObjectInspectionData, param2:WiredObjectInspectionData) : void
      {
         if(param2 == null)
         {
            clearHighlights();
         }
         if(param2 != null && _highlightingForFurni != -1 && (param2.type != WiredInputSourcePicker._SafeStr_4603 || param2.objectId != _highlightingForFurni))
         {
            clearHighlights();
         }
         if(param1 == null || param2 == null || param1.type != param2.type || param1.objectId != param2.objectId || param1.userIndex != param2.userIndex)
         {
            createVariableBubble.visible = false;
         }
      }
      
      private function clearHighlights() : void
      {
         _highlighter.clear();
         _highlightingForFurni = -1;
      }
      
      override public function stopViewing() : void
      {
         super.stopViewing();
         clearHighlights();
         createVariableBubble.visible = false;
      }
      
      private function updateTableUI() : void
      {
         var _loc4_:WiredVariable = null;
         var _loc5_:_SafeCls_481 = null;
         var _loc1_:Array = null;
         var _loc3_:Boolean = false;
         var _loc2_:* = undefined;
         if(_SafeStr_4597 == STATE_NOTHING)
         {
            _SafeStr_5103.clear();
            Util.disableSection(variableValuesTableContainer);
         }
         else if(_SafeStr_4597 == STATE_DISPLAYING)
         {
            if(!variableValuesTableContainer.isEnabled())
            {
               Util.disableSection(variableValuesTableContainer,false);
            }
            _loc5_ = _SafeStr_4556.variableValues;
            _loc1_ = [];
            for each(var _loc6_ in _loc5_.getKeys())
            {
               _loc4_ = _SafeStr_6056[_loc6_];
               if(_loc4_ != null)
               {
                  _loc1_.push(_loc4_);
               }
            }
            Util.sortVariables(_loc1_);
            _loc3_ = getObjectIdForType() == _SafeStr_10113 && _SafeStr_4556.type == _SafeStr_9102;
            _loc2_ = new Vector.<ITableObject>();
            for each(_loc4_ in _loc1_)
            {
               if(!_loc4_.isInvisible)
               {
                  _loc2_.push(new VariableValueTableObject(_loc4_,_loc5_.getValue(_loc4_.variableId),controller.hasWritePermission,_loc3_,controller.roomEvents));
               }
            }
            _SafeStr_5103.setObjects(_loc2_);
            _SafeStr_10113 = getObjectIdForType();
            _SafeStr_9102 = _SafeStr_4556.type;
         }
         updateButtonsUI();
      }
      
      private function updateButtonsUI() : void
      {
         var _loc3_:VariableValueTableObject = null;
         var _loc2_:Boolean = false;
         var _loc1_:Boolean = false;
         if(controller.hasWritePermission)
         {
            _loc3_ = _SafeStr_5103.selected as VariableValueTableObject;
            if(_SafeStr_4556 != null && _SafeStr_4556.type != VariableExtraSourceTypes.GLOBAL_SOURCE)
            {
               if(_loc3_ != null && _loc3_.variable != null && _loc3_.variable.canCreateAndDelete)
               {
                  _loc2_ = true;
               }
               _loc1_ = true;
            }
         }
         Util.disableSection(deleteVariableButton,!_loc2_);
         Util.disableSection(addVariableButton,!_loc1_);
      }
      
      private function onRowSelected(param1:VariableValueTableObject) : void
      {
         var _loc2_:VariableValueTableObject = null;
         updateButtonsUI();
         if(param1 == null && _SafeStr_7349 != -1)
         {
            _loc2_ = _SafeStr_5103.getObjectByIndex(_SafeStr_7349) as VariableValueTableObject;
            _SafeStr_5103.trySelect(_loc2_);
            _SafeStr_7349 = -1;
         }
      }
      
      private function onAllVariables(param1:Vector.<WiredVariable>) : void
      {
         _SafeStr_6056 = new Dictionary();
         for each(var _loc2_ in param1)
         {
            _SafeStr_6056[_loc2_.variableId] = _loc2_;
         }
         if(_SafeStr_4597 != STATE_AWAITING_VARIABLES)
         {
            return;
         }
         _SafeStr_4597 = STATE_DISPLAYING;
         updateTableUI();
         updateLoadingState();
         updatePreviewUI();
      }
      
      private function onSelectVariableType(param1:int) : void
      {
         clearDataAndState();
         initializeInterface();
         if(param1 == VariableExtraSourceTypes.GLOBAL_SOURCE)
         {
            _SafeStr_4597 = STATE_FETCHING_HOLDING_VARIABLES;
            requestVariablesForObject(param1,0);
            updateLoadingState();
         }
         updatePreviewUI();
         updateButtonsUI();
      }
      
      private function requestVariablesForObject(param1:int, param2:int) : void
      {
         _SafeStr_8981 = getTimer();
         controller.send(new _SafeCls_3097(param1,param2));
      }
      
      public function inspectFurni(param1:int, param2:Boolean = false) : void
      {
         if(!isViewing)
         {
            return;
         }
         if(pinCheckbox.isSelected && _SafeStr_4597 == STATE_DISPLAYING && !param2)
         {
            return;
         }
         if(param2)
         {
            pinCheckbox.select();
         }
         var _loc3_:Boolean = _SafeStr_4965.selectedType == WiredInputSourcePicker._SafeStr_4603;
         if(param2 && !_loc3_)
         {
            _SafeStr_4965.selectedType = WiredInputSourcePicker._SafeStr_4603;
            updatePreviewUI();
         }
         else if(!_loc3_)
         {
            return;
         }
         if(_SafeStr_4965.selectedType == WiredInputSourcePicker._SafeStr_4603)
         {
            if(_SafeStr_4556 != null && _SafeStr_4556.type == WiredInputSourcePicker._SafeStr_4603 && _SafeStr_4556.objectId == param1)
            {
               return;
            }
            _SafeStr_4597 = STATE_FETCHING_HOLDING_VARIABLES;
            updateLoadingState();
            requestVariablesForObject(WiredInputSourcePicker._SafeStr_4603,param1);
         }
      }
      
      public function inspectUser(param1:int, param2:Boolean = false) : void
      {
         if(!isViewing)
         {
            return;
         }
         if(pinCheckbox.isSelected && _SafeStr_4597 == STATE_DISPLAYING && !param2)
         {
            return;
         }
         if(param2)
         {
            pinCheckbox.select();
         }
         var _loc3_:Boolean = _SafeStr_4965.selectedType == WiredInputSourcePicker.USER_SOURCE;
         if(param2 && !_loc3_)
         {
            _SafeStr_4965.selectedType = WiredInputSourcePicker.USER_SOURCE;
            updatePreviewUI();
         }
         else if(!_loc3_)
         {
            return;
         }
         if(_SafeStr_4965.selectedType == WiredInputSourcePicker.USER_SOURCE)
         {
            if(_SafeStr_4556 != null && _SafeStr_4556.type == WiredInputSourcePicker.USER_SOURCE && _SafeStr_4556.userIndex == param1)
            {
               return;
            }
            _SafeStr_4597 = STATE_FETCHING_HOLDING_VARIABLES;
            updateLoadingState();
            requestVariablesForObject(WiredInputSourcePicker.USER_SOURCE,param1);
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(controller != null && controller.variablesSynchronizer != null)
         {
            controller.variablesSynchronizer.removeListener(onAllVariables);
         }
         _SafeStr_4965.dispose();
         _SafeStr_4965 = null;
         _SafeStr_5103.dispose();
         _SafeStr_5103 = null;
         _SafeStr_4597 = STATE_NOTHING;
         _SafeStr_6056 = null;
         _SafeStr_4556 = null;
         _SafeStr_5561.dispose();
         _SafeStr_5561 = null;
         _highlighter.dispose();
         _highlighter = null;
         super.dispose();
      }
      
      public function update(param1:uint) : void
      {
         if(!isViewing)
         {
            return;
         }
         _SafeStr_4965.update(param1);
         var _loc2_:int = getTimer();
         if(_SafeStr_8981 < _loc2_ - POLL_VARIABLES_MS && isDataReady())
         {
            maybePollNewVariables();
         }
         _highlighter.update(param1);
      }
      
      private function get variableValuesTableContainer() : _SafeCls_1828
      {
         return container.findChildByName("variable_values_table_container") as _SafeCls_1828;
      }
      
      private function get typePickerContainer() : _SafeCls_1828
      {
         return container.findChildByName("type_picker_container") as _SafeCls_1828;
      }
      
      private function get previewContainer() : _SafeCls_1828
      {
         return container.findChildByName("preview_container") as _SafeCls_1828;
      }
      
      private function get pinContainer() : _SafeCls_1828
      {
         return container.findChildByName("pin_option_container") as _SafeCls_1828;
      }
      
      private function get pinCheckbox() : _SafeCls_1857
      {
         return container.findChildByName("pin_checkbox") as _SafeCls_1857;
      }
      
      private function get highlightWiredButton() : _SafeCls_2168
      {
         return container.findChildByName("highlight_wired_btn") as _SafeCls_2168;
      }
      
      private function get deleteVariableButton() : _SafeCls_2013
      {
         return container.findChildByName("delete_var_btn") as _SafeCls_2013;
      }
      
      private function get addVariableButton() : _SafeCls_2013
      {
         return container.findChildByName("add_var_btn") as _SafeCls_2013;
      }
      
      private function get createVariableBubble() : _SafeCls_3721
      {
         return container.findChildByName("create_var_bubble") as _SafeCls_3721;
      }
      
      private function get variablePickerContainer() : _SafeCls_1828
      {
         return createVariableBubble.findChildByName("var_picker_container") as _SafeCls_1828;
      }
      
      private function get valueInputBorder() : _SafeCls_2254
      {
         return createVariableBubble.findChildByName("value_input_border") as _SafeCls_2254;
      }
      
      private function get valueInput() : ITextWindow
      {
         return createVariableBubble.findChildByName("value_input") as ITextWindow;
      }
      
      private function get createVariableButton() : _SafeCls_2013
      {
         return createVariableBubble.findChildByName("create_var_btn") as _SafeCls_2013;
      }
      
      private function get variableSettingContainer() : _SafeCls_1828
      {
         return createVariableBubble.findChildByName("variable_setting") as _SafeCls_1828;
      }
      
      private function get valueSettingContainer() : _SafeCls_1828
      {
         return createVariableBubble.findChildByName("value_setting") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2847 = "_-lC"
 * @identifier _SafeCls_3097 = "_-G1H"
 * @identifier _SafeCls_3452 = "_-P2c"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeCls_3855 = "_-R2W"
 * @identifier _SafeCls_4262 = "_-v1L"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_4965 = "_-k1k"
 * @identifier _SafeStr_5103 = "_-C2g"
 * @identifier _SafeStr_5561 = "_-s1Y"
 * @identifier _SafeStr_6056 = "_-Rh"
 * @identifier _SafeStr_6148 = "_-T1n"
 * @identifier _SafeStr_7349 = "_-v1W"
 * @identifier _SafeStr_8981 = "_-G1A"
 * @identifier _SafeStr_9102 = "_-A12"
 * @identifier _SafeStr_10113 = "_-h1m"
 * @identifier _SafeStr_10452 = "_-T2"
 */
