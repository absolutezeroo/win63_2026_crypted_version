package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_3851._SafeCls_4123;
   import _SafePkg_2576._SafeCls_2575;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNode;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNodeListView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonConfigs;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class NewVariablePicker implements _SafeCls_47
   {
      
      public static var UNSPECIFIED_TYPE:int = 2147483647;
      
      private var _disposed:Boolean = false;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_5598:_SafeCls_1828;
      
      private var _SafeStr_8223:IRegionWindow;
      
      private var _isExpanded:Boolean = false;
      
      private var _SafeStr_6623:Function;
      
      private var _SafeStr_8516:Function;
      
      private var _showFilteredVariables:Boolean = true;
      
      private var _allVariables:_SafeCls_2575;
      
      private var _filteredVariables:Vector.<WiredVariable>;
      
      private var _selected:WiredVariable;
      
      private var _SafeStr_5920:int;
      
      private var _SafeStr_6683:Dictionary;
      
      private var _SafeStr_10091:String;
      
      private var _SafeStr_5569:Boolean;
      
      private var _SafeStr_4769:ExpandedVariablePickerView = null;
      
      public function NewVariablePicker(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_1828, param3:Function = null, param4:Function = null, param5:WiredStyle = null)
      {
         super();
         _roomEvents = param1;
         _container = param2;
         _SafeStr_6623 = param3;
         _SafeStr_8516 = param4;
         _SafeStr_6683 = new Dictionary();
         _SafeStr_8223 = _container.findChildByName("input_field_region") as IRegionWindow;
         _SafeStr_5598 = _container.findChildByName("expanded_view_wrapper") as _SafeCls_1828;
         _SafeStr_5598.desktop.addChild(_SafeStr_5598);
         _SafeStr_5598.visible = false;
         setWiredStyle(param5);
         inputFieldRegion.addEventListener("WME_CLICK",onTextRegionClick);
         inputField.addEventListener("WME_CLICK",onTextRegionClick);
         cancelSearchButton.addEventListener("WME_CLICK",onCancelSearch);
         inputField.addEventListener("WE_CHANGE",onChangeQuery);
         inputField.addEventListener("WKE_KEY_UP",onKeyUp);
         inputPlaceholderText.visible = true;
         expandedWindowWrapper.setParamFlag(16,false);
         expandedWindowWrapper.addEventListener("WE_DEACTIVATED",onDeactivate);
         collapseView(true);
      }
      
      private function setWiredStyle(param1:WiredStyle) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.name == "illumina")
         {
            collapsedView.style = 105;
            _SafeStr_5598.findChildByName("expanded_view").style = 105;
         }
      }
      
      public function init(param1:_SafeCls_2575, param2:String, param3:int) : void
      {
         _allVariables = param1;
         _SafeStr_5920 = param3;
         _SafeStr_10091 = param2;
         _SafeStr_5569 = false;
         _SafeStr_6683 = new Dictionary();
         _filteredVariables = filteredAllVariables;
         select(findVariableById(param2),true);
         if(_SafeStr_4769 != null)
         {
            _SafeStr_4769.selectTab(_SafeStr_4769.tabById(determineInitialTab()));
         }
      }
      
      public function set variableTarget(param1:int) : void
      {
         if(param1 == _SafeStr_5920)
         {
            return;
         }
         collapseView();
         updateSelected();
         _SafeStr_5920 = param1;
         _filteredVariables = filteredAllVariables;
         if(param1 in _SafeStr_6683)
         {
            select(_SafeStr_6683[param1]);
         }
         else
         {
            select(null);
         }
      }
      
      public function get variableTarget() : int
      {
         return _SafeStr_5920;
      }
      
      private function findVariableById(param1:String) : WiredVariable
      {
         for each(var _loc2_ in _filteredVariables)
         {
            if(_loc2_.variableId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get filteredVariables() : Vector.<WiredVariable>
      {
         return _filteredVariables;
      }
      
      public function filteredVariableById(param1:String) : WiredVariable
      {
         for each(var _loc2_ in _filteredVariables)
         {
            if(_loc2_.variableId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function get filteredAllVariables() : Vector.<WiredVariable>
      {
         if(_allVariables == null || _allVariables.variables == null)
         {
            return new Vector.<WiredVariable>();
         }
         var _loc1_:Vector.<WiredVariable> = new Vector.<WiredVariable>();
         for each(var _loc2_ in _allVariables.variables)
         {
            if((_SafeStr_6623 == null || _showFilteredVariables || _SafeStr_6623(_loc2_)) && _loc2_.variableName != "" && (_loc2_.variableTarget == _SafeStr_5920 || _SafeStr_5920 == UNSPECIFIED_TYPE))
            {
               if(!(_loc2_.isInvisible && _SafeStr_10091 != _loc2_.variableId))
               {
                  _loc1_.push(_loc2_);
               }
            }
         }
         return _loc1_;
      }
      
      public function select(param1:WiredVariable, param2:Boolean = false) : void
      {
         collapseView();
         _SafeStr_6683[_SafeStr_5920] = param1;
         _selected = param1;
         inputField.text = param1?.variableName;
         updatePlaceholder();
         if(!param2 && _SafeStr_8516 != null)
         {
            _SafeStr_8516(param1);
         }
         _SafeStr_5569 = false;
      }
      
      public function get expandedView() : ExpandedVariablePickerView
      {
         return _SafeStr_4769;
      }
      
      private function updateSelected() : void
      {
         var _loc1_:WiredVariable = filteredVariableByDisplayName(inputField.text);
         if(_loc1_ != null && _selected != _loc1_)
         {
            select(_loc1_);
         }
         if(inputField.text == "" && _selected != null)
         {
            select(null);
         }
      }
      
      public function get selected() : WiredVariable
      {
         updateSelected();
         return _selected;
      }
      
      public function finalize() : void
      {
         updateSelected();
         if(_selected != null)
         {
            _roomEvents.variablePickerHelper.addToHistory(_selected);
         }
      }
      
      private function collapseView(param1:Boolean = false) : void
      {
         if(!_isExpanded && !param1)
         {
            return;
         }
         _isExpanded = false;
         collapsedView.visible = true;
         expandedWindowWrapper.visible = false;
         expandedWindowWrapper.deactivate();
         moveInputField(searchWrapperCollapsed);
         if(_SafeStr_4769 != null)
         {
            _SafeStr_4769.onHide();
         }
      }
      
      private function expandView() : void
      {
         if(_isExpanded)
         {
            return;
         }
         _isExpanded = true;
         collapsedView.visible = false;
         var _loc1_:Point = new Point();
         _container.getGlobalPosition(_loc1_);
         _loc1_.y -= searchWrapperExpanded.y;
         expandedWindowWrapper.setGlobalPosition(_loc1_);
         expandedWindowWrapper.visible = true;
         expandedWindowWrapper.activate();
         moveInputField(searchWrapperExpanded);
         inputField.focus();
         showExpand();
         _SafeStr_5569 = false;
      }
      
      private function showExpand() : void
      {
         if(_SafeStr_4769 != null)
         {
            _SafeStr_4769.onVisible();
            return;
         }
         _SafeStr_4769 = new ExpandedVariablePickerView(this,expandedWindowWrapper);
         _SafeStr_4769.selectTab(_SafeStr_4769.tabById(determineInitialTab()));
      }
      
      private function determineInitialTab() : int
      {
         if(_selected == null)
         {
            return TabButtonConfigs.USER_CREATED_TAB_ID;
         }
         if(_selected.variableType == _SafeCls_4123._SafeStr_9781)
         {
            return TabButtonConfigs._SafeStr_10216;
         }
         if(_selected.variableType == _SafeCls_4123.INTERNAL)
         {
            return TabButtonConfigs.INTERNAL_TAB_ID;
         }
         return TabButtonConfigs.USER_CREATED_TAB_ID;
      }
      
      private function moveInputField(param1:_SafeCls_1828) : void
      {
         _SafeCls_1828(inputFieldRegion.parent).removeChild(inputFieldRegion);
         param1.addChild(inputFieldRegion);
         inputFieldRegion.width = param1.width;
         inputFieldRegion.height = param1.height;
      }
      
      private function onDeactivate(param1:_SafeCls_1884) : void
      {
         var _loc2_:WiredVariable = null;
         if(_SafeStr_5569)
         {
            _loc2_ = filteredVariableByDisplayName(inputField.text);
            if(_loc2_ != null)
            {
               select(_loc2_);
            }
            else
            {
               select(_selected);
            }
            _SafeStr_5569 = false;
         }
         collapseView();
      }
      
      private function filteredVariableByDisplayName(param1:String) : WiredVariable
      {
         var _loc2_:String = null;
         for each(var _loc3_ in _filteredVariables)
         {
            if(!(_SafeStr_6623 != null && !_SafeStr_6623(_loc3_)))
            {
               if(_loc3_.variableName.toLowerCase() == param1.toLowerCase())
               {
                  return _loc3_;
               }
               _loc2_ = _loc3_.variableName;
               if(param1.toLowerCase() == _loc2_.toLowerCase())
               {
                  return _loc3_;
               }
            }
         }
         return null;
      }
      
      private function onKeyUp(param1:WindowKeyboardEvent) : void
      {
         var _loc4_:WiredVariable = null;
         var _loc3_:TabButtonView = null;
         var _loc5_:VariableNodeListView = null;
         var _loc2_:VariableNode = null;
         if(param1.keyCode == 27)
         {
            collapseView();
         }
         else if(param1.keyCode == 13)
         {
            _loc4_ = filteredVariableByDisplayName(inputField.text);
            if(_loc4_ != null)
            {
               select(_loc4_);
               return;
            }
            if(inputField.text == "")
            {
               select(null);
               return;
            }
            if(_SafeStr_4769 != null && _isExpanded)
            {
               _loc3_ = _SafeStr_4769.selectedTab;
               if(_loc3_ != null && _loc3_.tabConfig.tabId == TabButtonConfigs._SafeStr_8853)
               {
                  _loc5_ = _SafeStr_4769.activeItemsView;
                  if(_loc5_ != null && _loc5_.childNodes.length >= 1)
                  {
                     _loc2_ = _loc5_.childNodes[0].variableNode;
                     if(_loc2_.variable != null && _loc2_.canBeSelected(this))
                     {
                        select(_loc2_.variable);
                     }
                  }
                  else
                  {
                     select(null);
                  }
               }
            }
         }
      }
      
      private function onChangeQuery(param1:_SafeCls_1884) : void
      {
         if(_isExpanded && _SafeStr_4769 != null)
         {
            _SafeStr_4769.selectTab(_SafeStr_4769.tabById(TabButtonConfigs._SafeStr_8853),true);
         }
         updatePlaceholder();
         _SafeStr_5569 = true;
      }
      
      private function updatePlaceholder() : void
      {
         cancelSearchButton.visible = inputField.text.length > 0;
         inputPlaceholderText.visible = inputField.text.length == 0;
      }
      
      private function onTextRegionClick(param1:WindowMouseEvent) : void
      {
         inputField.focus();
         expandView();
      }
      
      private function onCancelSearch(param1:WindowMouseEvent) : void
      {
         inputField.text = "";
         select(null);
         updatePlaceholder();
         inputField.focus();
         expandView();
      }
      
      public function get showFilteredVariables() : Boolean
      {
         return _showFilteredVariables;
      }
      
      public function get variableFilter() : Function
      {
         return _SafeStr_6623;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4769 != null)
         {
            _SafeStr_5598.desktop.removeChild(_SafeStr_5598);
            _SafeStr_4769.dispose();
            _SafeStr_4769 = null;
         }
         _container = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set width(param1:int) : void
      {
         _container.width = param1;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _container;
      }
      
      private function get collapsedView() : _SafeCls_2254
      {
         return _container.findChildByName("collapsed_view") as _SafeCls_2254;
      }
      
      private function get expandedWindowWrapper() : _SafeCls_1828
      {
         return _SafeStr_5598;
      }
      
      private function get inputFieldRegion() : IRegionWindow
      {
         return _SafeStr_8223;
      }
      
      private function get inputPlaceholderText() : ITextWindow
      {
         return _SafeStr_8223.findChildByName("input_placeholder_text") as ITextWindow;
      }
      
      public function get inputField() : ITextFieldWindow
      {
         return _SafeStr_8223.findChildByName("input_field") as ITextFieldWindow;
      }
      
      private function get searchWrapperCollapsed() : _SafeCls_1828
      {
         return _container.findChildByName("search_wrapper_collapsed") as _SafeCls_1828;
      }
      
      private function get searchWrapperExpanded() : _SafeCls_1828
      {
         return _SafeStr_5598.findChildByName("search_wrapper_expanded") as _SafeCls_1828;
      }
      
      private function get cancelSearchButton() : IRegionWindow
      {
         return _SafeStr_5598.findChildByName("cancel_search") as IRegionWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2575 = "_-WJ"
 * @identifier _SafeCls_4123 = "_-h1g"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4769 = "_-x1D"
 * @identifier _SafeStr_5569 = "_-xD"
 * @identifier _SafeStr_5598 = "_-42P"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_6623 = "_-71C"
 * @identifier _SafeStr_6683 = "_-b1G"
 * @identifier _SafeStr_8223 = "_-vR"
 * @identifier _SafeStr_8516 = "_-41F"
 * @identifier _SafeStr_8853 = "_-oG"
 * @identifier _SafeStr_9781 = "_-p1p"
 * @identifier _SafeStr_10091 = "_-D12"
 * @identifier _SafeStr_10216 = "_-v0"
 */
