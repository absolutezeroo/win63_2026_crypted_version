package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.views
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.MenuPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements.MenuItem;
   
   public class MenuItemView implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _window:IRegionWindow;
      
      private var _SafeStr_7529:MenuPreset;
      
      private var _SafeStr_4967:MenuItem;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _SafeStr_7979:Boolean = false;
      
      private var _SafeStr_6948:Boolean = false;
      
      private var _ignoreEvents:Boolean = false;
      
      public function MenuItemView(param1:MenuPreset, param2:MenuItem)
      {
         super();
         _SafeStr_7529 = param1;
         _SafeStr_4967 = param2;
         _window = param1.menuItemTemplate.clone() as IRegionWindow;
         textWindow.text = param2.name;
         checkboxWindow.visible = param2.hasCheckbox;
         if(param2.tooltip != null && param2.tooltip.length > 0)
         {
            _window.toolTipCaption = param2.tooltip;
         }
         _window.addEventListener("WME_OVER",onHover);
         _window.addEventListener("WME_OUT",onHoverEnd);
         _window.addEventListener("WME_CLICK",onClick);
         checkboxWindow.addEventListener("WME_OVER",onCheckboxHover);
         checkboxWindow.addEventListener("WME_OUT",onCheckboxHoverEnd);
         checkboxWindow.addEventListener("WE_SELECTED",onSelectedChange);
         checkboxWindow.addEventListener("WE_UNSELECTED",onSelectedChange);
         updateUI();
      }
      
      private function onSelectedChange(param1:_SafeCls_1884) : void
      {
         if(_ignoreEvents)
         {
            return;
         }
         if(_SafeStr_4967.selectedChange != null)
         {
            _SafeStr_4967.selectedChange(checkboxWindow.isSelected);
         }
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6948)
         {
            return;
         }
         if(_SafeStr_4967.hasCheckbox)
         {
            selected = !selected;
         }
         if(_SafeStr_4967.onClick != null)
         {
            _SafeStr_4967.onClick();
         }
         if(!_SafeStr_4967.hasCheckbox)
         {
            _SafeStr_7529.requestClose();
         }
      }
      
      private function onHoverEnd(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateUI();
      }
      
      private function onHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateUI();
      }
      
      private function onCheckboxHoverEnd(param1:WindowMouseEvent) : void
      {
         _SafeStr_7979 = false;
         updateUI();
      }
      
      private function onCheckboxHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_7979 = true;
         updateUI();
      }
      
      private function updateUI() : void
      {
         _window.background = (_SafeStr_5943 || _SafeStr_7979) && !_SafeStr_6948;
         Util.disableSection(_window,_SafeStr_6948);
      }
      
      public function get selected() : Boolean
      {
         if(_SafeStr_4967.hasCheckbox)
         {
            return checkboxWindow.isSelected;
         }
         return false;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _ignoreEvents = true;
         if(_SafeStr_4967.hasCheckbox)
         {
            if(param1)
            {
               checkboxWindow.select();
            }
            else
            {
               checkboxWindow.unselect();
            }
            if(_SafeStr_4967.selectedChange != null)
            {
               _SafeStr_4967.selectedChange(checkboxWindow.isSelected);
            }
            if(_SafeStr_4967.onClick != null)
            {
               _SafeStr_4967.onClick();
            }
         }
         _ignoreEvents = false;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_6948;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         _SafeStr_6948 = param1;
         updateUI();
      }
      
      public function get requestedMinWidth() : int
      {
         return textWindow.x + textWindow.width;
      }
      
      public function get menuItem() : MenuItem
      {
         return _SafeStr_4967;
      }
      
      public function get window() : IRegionWindow
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _window = null;
         _SafeStr_7529 = null;
         _SafeStr_4967 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get textWindow() : ITextWindow
      {
         return _window.findChildByName("text") as ITextWindow;
      }
      
      private function get checkboxWindow() : _SafeCls_1857
      {
         return _window.findChildByName("checkbox") as _SafeCls_1857;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4967 = "_-C1p"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6948 = "_-Si"
 * @identifier _SafeStr_7529 = "_-W2t"
 * @identifier _SafeStr_7979 = "_-7q"
 */
