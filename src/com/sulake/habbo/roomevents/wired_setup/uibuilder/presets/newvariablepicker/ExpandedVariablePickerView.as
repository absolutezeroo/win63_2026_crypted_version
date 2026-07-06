package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNode;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview.VariableNodeListView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonConfig;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonConfigs;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.tabbuttons.TabButtonView;
   
   public class ExpandedVariablePickerView implements _SafeCls_47
   {
      
      private var _picker:NewVariablePicker;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_8214:IRegionWindow;
      
      private var _overviewTemplate:_SafeCls_2254;
      
      private var _SafeStr_6749:Vector.<TabButtonView>;
      
      private var _SafeStr_6563:TabButtonConfigs;
      
      private var _SafeStr_5098:TabButtonView;
      
      private var _SafeStr_4840:VariableNodeListView;
      
      private var _disposed:Boolean = false;
      
      public function ExpandedVariablePickerView(param1:NewVariablePicker, param2:_SafeCls_1828)
      {
         var _loc7_:int = 0;
         var _loc3_:TabButtonView = null;
         super();
         _picker = param1;
         _window = param2;
         _SafeStr_8214 = buttonList.removeListItemAt(0) as IRegionWindow;
         _overviewTemplate = contentBox.removeChild(contentBox.getChildByName("variable_overview_template")) as _SafeCls_2254;
         contentBox.removeChild(contentBox.getChildByName("node_template"));
         _SafeStr_6563 = new TabButtonConfigs(param1);
         _SafeStr_6749 = new Vector.<TabButtonView>();
         expandedWindow.width = param1.window.width;
         var _loc5_:int = (expandedWindow.width - 3) / _SafeStr_6563.tabButtons.length;
         var _loc4_:int = _loc5_ % _SafeStr_6563.tabButtons.length;
         for each(var _loc6_ in _SafeStr_6563.tabButtons)
         {
            _loc7_ = 0;
            if(_loc4_ > 0)
            {
               _loc7_ += 1;
               _loc4_ -= 1;
            }
            _loc3_ = new TabButtonView(this,_loc6_,_loc5_ + _loc7_);
            _SafeStr_6749.push(_loc3_);
            buttonList.addListItem(_loc3_.window);
         }
      }
      
      internal function onHide() : void
      {
         if(_SafeStr_4840 != null)
         {
            contentBox.removeChild(_SafeStr_4840.window);
            _SafeStr_4840.dispose();
            _SafeStr_4840 = null;
         }
      }
      
      internal function onVisible() : void
      {
         loadTab(_SafeStr_5098.tabConfig);
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _picker.roomEvents;
      }
      
      public function tabById(param1:int) : TabButtonView
      {
         for each(var _loc2_ in _SafeStr_6749)
         {
            if(_loc2_.tabConfig.tabId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function get selectedTab() : TabButtonView
      {
         return _SafeStr_5098;
      }
      
      public function get activeItemsView() : VariableNodeListView
      {
         return _SafeStr_4840;
      }
      
      public function selectTab(param1:TabButtonView, param2:Boolean = false) : void
      {
         if(_SafeStr_5098 == param1)
         {
            if(param2 && _SafeStr_5098 != null)
            {
               loadTab(_SafeStr_5098.tabConfig);
            }
            return;
         }
         if(_SafeStr_5098 != null)
         {
            _SafeStr_5098.active = false;
            _SafeStr_5098 = null;
         }
         if(param1 != null)
         {
            _SafeStr_5098 = param1;
            _SafeStr_5098.active = true;
            loadTab(_SafeStr_5098.tabConfig);
         }
         _picker.inputField.focus();
      }
      
      public function loadTab(param1:TabButtonConfig) : void
      {
         var _loc2_:* = undefined;
         if(_SafeStr_4840 != null)
         {
            contentBox.removeChild(_SafeStr_4840.window);
            _SafeStr_4840.dispose();
            _SafeStr_4840 = null;
         }
         var _loc3_:VariableNode = param1.filteredVariables();
         if(_loc3_.childrenCount == 0)
         {
            emptyContainer.visible = true;
            contentBox.height = emptyContainer.height;
         }
         else
         {
            _loc2_ = _loc3_.children;
            emptyContainer.visible = false;
            _SafeStr_4840 = new VariableNodeListView(_picker,_loc2_,contentBox.width,true);
            contentBox.addChild(_SafeStr_4840.window);
            contentBox.height = _SafeStr_4840.window.height;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         buttonList.removeListItems();
         for each(var _loc1_ in _SafeStr_6749)
         {
            _loc1_.dispose();
         }
         if(_SafeStr_4840 != null)
         {
            _SafeStr_4840.dispose();
            _SafeStr_4840 = null;
         }
         _SafeStr_6749 = null;
         _picker = null;
         _window = null;
         _SafeStr_8214 = null;
         _SafeStr_6563 = null;
         _SafeStr_5098 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get tabButtonTemplate() : IRegionWindow
      {
         return _SafeStr_8214;
      }
      
      public function get overviewTemplate() : _SafeCls_2254
      {
         return _overviewTemplate;
      }
      
      private function get buttonList() : IItemListWindow
      {
         return _window.findChildByName("button_list") as IItemListWindow;
      }
      
      private function get expandedWindow() : _SafeCls_2254
      {
         return _window.findChildByName("expanded_view") as _SafeCls_2254;
      }
      
      private function get contentBox() : _SafeCls_1828
      {
         return _window.findChildByName("content_box") as _SafeCls_1828;
      }
      
      private function get emptyContainer() : _SafeCls_1828
      {
         return _window.findChildByName("empty_container") as _SafeCls_1828;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4840 = "_-L8"
 * @identifier _SafeStr_5098 = "_-iA"
 * @identifier _SafeStr_6563 = "_-L2w"
 * @identifier _SafeStr_6749 = "_-Ij"
 * @identifier _SafeStr_8214 = "_-S1l"
 */
