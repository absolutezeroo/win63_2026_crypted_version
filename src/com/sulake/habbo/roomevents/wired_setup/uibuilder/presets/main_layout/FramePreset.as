package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import _SafePkg_3005._SafeCls_3004;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2147;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionTypeCodes;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.ListScrollParams;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.*;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.interfaces.IListPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.MenuPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements.MenuItem;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class FramePreset extends WiredUIPreset
   {
      
      private static const MENU_COPY:int = 0;
      
      private static const MENU_PASTE:int = 1;
      
      private static const MENU_COPY_INTO:int = 2;
      
      private static const MENU_CLEAR_PICKS:int = 3;
      
      private static const MENU_RESET:int = 4;
      
      private static const MENU_OPEN_CREATOR_TOOLS:int = 5;
      
      private static const MENU_SAVE:int = 6;
      
      private static const MENU_CLOSE:int = 7;
      
      protected var _frame:_SafeCls_2110;
      
      protected var _headerPreset:HeaderPreset;
      
      protected var _SafeStr_4836:IListPreset;
      
      private var _SafeStr_7139:Function;
      
      private var _holderKey:String;
      
      private var _code:int;
      
      private var _leftRightMargin:int;
      
      private var _topBottomMargin:int;
      
      private var _ignoreEvents:Boolean;
      
      private var _SafeStr_10296:Boolean;
      
      private var _scrollParams:ListScrollParams;
      
      private var _SafeStr_4796:MenuPreset;
      
      public function FramePreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Function, param6:String, param7:int, param8:Boolean = false, param9:Boolean = false, param10:ListScrollParams = null)
      {
         super(param1,param2,param3);
         _SafeStr_7139 = param5;
         _holderKey = param6;
         _code = param7;
         _SafeStr_10296 = param9;
         _scrollParams = param10;
         _frame = param3.createFrame();
         _leftRightMargin = _frame.width - _frame.margins.right + _frame.margins.left;
         _topBottomMargin = _frame.height - _frame.margins.bottom + _frame.margins.top;
         createListView(param4);
         _SafeStr_4836.window.addEventListener("WE_RESIZED",onContentsResized);
         _frame.findChildByTag("close").addEventListener("WME_CLICK",onCloseClicked);
         _frame.content.addChild(_SafeStr_4836.window);
         _frame.color = _SafeStr_4572.frameColor;
         if(param8)
         {
            _frame.setParamFlag(65536,true);
            _frame.addEventListener("WE_RESIZED",onFrameResized);
         }
         if(_frame.menuButton != null && param9)
         {
            _frame.menuButtonVisible = true;
            _frame.menuButton.addEventListener("WME_CLICK",onMenuButtonClick);
            createMenuPreset();
         }
      }
      
      protected function createListView(param1:Array) : void
      {
         var _loc16_:SpacerPreset = null;
         var _loc8_:int = 0;
         var _loc17_:WiredUIPreset = null;
         var _loc2_:int = 0;
         var _loc13_:SpacerPreset = null;
         var _loc4_:SpacerPreset = null;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:ListScrollParams = null;
         var _loc15_:IListPreset = null;
         var _loc6_:Array = null;
         var _loc12_:int = _SafeStr_4572.sectionSpacing;
         var _loc10_:Array = [];
         var _loc9_:HeaderPreset = null;
         var _loc14_:FooterPreset = null;
         var _loc7_:Array = param1;
         if(_scrollParams != null && _scrollParams.stickyHeader && _loc7_.length > 0 && _loc7_[0] is HeaderPreset)
         {
            _loc9_ = param1[0] as HeaderPreset;
            _loc7_ = param1.slice(1,_loc7_.length);
         }
         if(_scrollParams != null && _scrollParams.stickyFooter && _loc7_.length > 0 && _loc7_[_loc7_.length - 1] is FooterPreset)
         {
            _loc14_ = _loc7_[_loc7_.length - 1] as FooterPreset;
            _loc7_ = _loc7_.slice(0,_loc7_.length - 1);
         }
         _loc8_ = 0;
         while(_loc8_ < _loc7_.length)
         {
            _loc17_ = _loc7_[_loc8_];
            if(_loc17_ is HeaderPreset)
            {
               _headerPreset = _loc17_ as HeaderPreset;
            }
            _loc10_.push(_loc17_);
            if(_loc8_ < _loc7_.length - 1)
            {
               _loc16_ = _SafeStr_4640.createSpacer(_loc12_);
               _loc17_.blendSpacer = _loc16_;
               _loc10_.push(_loc16_);
            }
            _loc8_++;
         }
         if(_scrollParams != null)
         {
            if(_loc9_ != null || _loc14_ != null)
            {
               _loc2_ = 0;
               if(_loc9_ != null)
               {
                  _loc2_ += _loc9_.window.height + _loc12_;
                  _loc13_ = _SafeStr_4640.createSpacer(_loc12_);
                  _loc10_.unshift(_loc13_);
               }
               if(_loc14_ != null)
               {
                  _loc2_ += _loc14_.window.height + _loc12_;
                  _loc4_ = _SafeStr_4640.createSpacer(_loc12_);
                  _loc10_.push(_loc4_);
               }
               _loc11_ = Math.max(0,_scrollParams.minHeight - _loc2_);
               _loc3_ = Math.max(_loc11_,_scrollParams.maxHeight - _loc2_);
               _loc5_ = new ListScrollParams(_scrollParams.alwaysShowScrollbar,_loc11_,_loc3_,false,false);
               _loc15_ = _SafeStr_4640.createScrollList(_loc10_,_loc5_);
               _loc15_.spacing = 0;
               _loc6_ = [];
               if(_loc9_ != null)
               {
                  _loc6_.push(_loc9_);
               }
               _loc6_.push(_loc15_);
               if(_loc14_ != null)
               {
                  _loc6_.push(_loc14_);
               }
               _SafeStr_4836 = _SafeStr_4640.createSimpleListView(true,_loc6_);
               _SafeStr_4836.spacing = 0;
               return;
            }
            _SafeStr_4836 = _SafeStr_4640.createScrollList(_loc10_,_scrollParams);
         }
         else
         {
            _SafeStr_4836 = _SafeStr_4640.createSimpleListView(true,_loc10_);
         }
         _SafeStr_4836.spacing = 0;
      }
      
      public function set title(param1:String) : void
      {
         _frame.caption = param1;
      }
      
      private function onMenuButtonClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4796)
         {
            _SafeStr_4796.requestOpen();
         }
      }
      
      public function refreshForNewTriggerable() : void
      {
         if(_SafeStr_4796)
         {
            _SafeStr_4796.setSelected(2,false);
            updateButtonDisabledStates();
         }
      }
      
      public function updateButtonDisabledStates() : void
      {
         var _loc1_:_SafeCls_2147 = null;
         var _loc2_:Boolean = false;
         if(_SafeStr_4796)
         {
            _loc1_ = _roomEvents.wiredCtrl;
            _loc2_ = _roomEvents.wiredMenu.hasWritePermission;
            _SafeStr_4796.setDisabled(0,!_loc2_);
            _SafeStr_4796.setDisabled(1,!_loc2_ || !_loc1_.hasCurrentElementInClipboard());
            _SafeStr_4796.setDisabled(2,!_loc2_);
            _SafeStr_4796.setDisabled(3,!_loc2_ || _loc1_.getStuffIds().length + _loc1_.getStuffIds2().length == 0);
            _SafeStr_4796.setDisabled(4,!_loc2_);
            _SafeStr_4796.setDisabled(5,false);
            _SafeStr_4796.setDisabled(6,!_loc2_);
            _SafeStr_4796.setDisabled(7,false);
         }
      }
      
      private function createMenuPreset() : void
      {
         var _loc1_:Array = [new MenuItem("${wiredfurni.params.menu.copy}",onCopyConfigMenuClick,"${wiredfurni.params.menu.copy_paste.tooltip}"),new MenuItem("${wiredfurni.params.menu.paste}",onPasteConfigMenuClick,"${wiredfurni.params.menu.copy_paste.tooltip}"),new MenuItem("${wiredfurni.params.menu.paste_into}",null,"${wiredfurni.params.menu.paste_into.tooltip}",true),MenuPreset.SPACER,new MenuItem("${wiredfurni.params.menu.clear_picks}",onClearPicksMenuClick),new MenuItem("${wiredfurni.params.menu.reset}",onResetMenuClick),MenuPreset.SPACER,new MenuItem("${wiredfurni.params.menu.open_menu}",onOpenMenuMenuClick),MenuPreset.SPACER,new MenuItem("${wiredfurni.params.menu.save}",onSaveMenuClick,"${wiredfurni.params.menu.save.tooltip}"),new MenuItem("${wiredfurni.params.menu.close}",onCloseMenuClick)];
         if(_holderKey == "action" && _code == ActionTypeCodes.RESET)
         {
            _loc1_.push(MenuPreset.SPACER);
            _loc1_.push(new MenuItem("Erase from existence",onEraseClick));
         }
         _SafeStr_4796 = _SafeStr_4640.createMenuPreset(_loc1_,_frame.menuButton);
      }
      
      private function onFrameResized(param1:_SafeCls_1884) : void
      {
         if(!_ignoreEvents)
         {
            resizeToWidth(_frame.width);
         }
      }
      
      private function onContentsResized(param1:_SafeCls_1884) : void
      {
         if(!_ignoreEvents)
         {
            fixHeight();
         }
      }
      
      private function onCloseClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7139 != null)
         {
            _SafeStr_7139();
         }
      }
      
      public function get isCopyingIntoMode() : Boolean
      {
         return _SafeStr_4796 != null && _SafeStr_4796.getSelected(2);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _frame;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _ignoreEvents = true;
         _frame.width = param1;
         _SafeStr_4836.resizeToWidth(param1 - _leftRightMargin);
         _ignoreEvents = false;
         fixHeight();
      }
      
      private function get headerFrameBackground() : _SafeCls_1728
      {
         return _frame.findChildByTag("wired_header_bg");
      }
      
      private function fixHeight() : void
      {
         _ignoreEvents = true;
         var _loc2_:int = _SafeStr_4836.window.height + _topBottomMargin;
         _frame.limits.minHeight = _loc2_;
         _frame.limits.maxHeight = _loc2_;
         _frame.height = _loc2_;
         _ignoreEvents = false;
         var _loc1_:_SafeCls_1728 = headerFrameBackground;
         if(_loc1_ != null && _headerPreset != null)
         {
            _loc1_.height = _headerPreset.window.height + _frame.margins.top + _SafeStr_4572.sectionSpacing;
         }
      }
      
      override protected function get childPresets() : Array
      {
         if(_SafeStr_4796 == null)
         {
            return [_SafeStr_4836];
         }
         return [_SafeStr_4836,_SafeStr_4796];
      }
      
      override public function dispose() : void
      {
         _SafeStr_4836.window.removeEventListener("WE_RESIZED",onContentsResized);
         _frame.removeEventListener("WE_RESIZED",onFrameResized);
         if(disposed)
         {
            return;
         }
         super.dispose();
         _frame.dispose();
         _frame = null;
         _SafeStr_4836 = null;
         _SafeStr_7139 = null;
         _SafeStr_4796 = null;
      }
      
      public function onCopyConfigMenuClick() : void
      {
         _roomEvents.wiredCtrl.createClipboardCopy();
      }
      
      public function onPasteConfigMenuClick() : void
      {
         _roomEvents.wiredCtrl.pasteFromClipboard();
      }
      
      public function onClearPicksMenuClick() : void
      {
         _roomEvents.wiredCtrl.clearStuffPicks();
      }
      
      public function onResetMenuClick() : void
      {
         _roomEvents.wiredCtrl.resetToDefault();
      }
      
      public function onOpenMenuMenuClick() : void
      {
         _roomEvents.context.createLinkEvent("wiredmenu/open");
      }
      
      public function onSaveMenuClick() : void
      {
         _roomEvents.wiredCtrl.update(1);
      }
      
      public function onCloseMenuClick() : void
      {
         _roomEvents.wiredCtrl.close();
      }
      
      public function onEraseClick() : void
      {
         _roomEvents.send(new _SafeCls_3004("wf15",_holderKey + _code));
         _roomEvents.wiredCtrl.close();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2147 = "_-u1o"
 * @identifier _SafeCls_3004 = "_-Q2A"
 * @identifier _SafePkg_3005 = "_-02s"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_4796 = "_-I11"
 * @identifier _SafeStr_4836 = "_-UL"
 * @identifier _SafeStr_7139 = "_-5t"
 * @identifier _SafeStr_10296 = "_-Ad"
 */
