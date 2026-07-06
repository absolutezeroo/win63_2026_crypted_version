package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.overview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class VariableNodeView implements _SafeCls_47
   {
      
      private static var HOVER_BG:uint = 4292927712;
      
      private static var MODE1_BG:uint = 4293914607;
      
      private static var MODE2_BG:uint = 4294638330;
      
      private var _variableNode:VariableNode;
      
      private var _picker:NewVariablePicker;
      
      private var _window:IRegionWindow;
      
      private var _style:WiredStyle;
      
      private var _SafeStr_6665:int;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _SafeStr_8291:Boolean = false;
      
      private var _SafeStr_8126:Boolean = false;
      
      private var _parent:VariableNodeListView;
      
      private var _SafeStr_7141:VariableNodeListView = null;
      
      private var _disposed:Boolean;
      
      public function VariableNodeView(param1:VariableNode, param2:NewVariablePicker, param3:VariableNodeListView, param4:int)
      {
         super();
         _variableNode = param1;
         _picker = param2;
         _SafeStr_6665 = param4;
         _parent = param3;
         _style = param2.roomEvents.wiredCtrl.wiredStyle;
         _window = param2.roomEvents.variablePickerHelper.acquireNodeView(_style);
         _SafeStr_8291 = param1.canBeSelected(param2);
         _SafeStr_8126 = param1.isDisabled(param2);
         icon.visible = param1.childrenCount > 0;
         nodeName.text = param1.name;
         _window.interactiveCursorDisabled = !_SafeStr_8291;
         nodeName.blend = _SafeStr_8126 ? 0.55 : 1;
         icon.blend = _SafeStr_8126 ? 0.55 : 1;
         _window.addEventListener("WME_CLICK",onClick);
         _window.addEventListener("WME_OVER",onOver);
         var _loc5_:_SafeCls_85 = _picker.roomEvents.localization;
         if(_SafeStr_8126)
         {
            _window.toolTipCaption = _loc5_.getLocalization("wiredfurni.variable_picker.tooltip_disabled");
         }
         else if(!_SafeStr_8291)
         {
            _window.toolTipCaption = _loc5_.getLocalization("wiredfurni.variable_picker.tooltip_not_selectable");
         }
         else
         {
            _window.toolTipCaption = "";
         }
         updateColoring();
      }
      
      private function updateColoring() : void
      {
         if(_SafeStr_5943)
         {
            _window.color = HOVER_BG;
         }
         else if(_SafeStr_6665 % 2 == 0)
         {
            _window.color = MODE1_BG;
         }
         else
         {
            _window.color = MODE2_BG;
         }
      }
      
      protected function onClick(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_8291)
         {
            return;
         }
         _picker.select(_variableNode.variable);
      }
      
      private function onOver(param1:WindowMouseEvent) : void
      {
         _parent.setHover(this);
      }
      
      internal function set hover(param1:Boolean) : void
      {
         if(_SafeStr_5943 == param1)
         {
            return;
         }
         _SafeStr_5943 = param1;
         updateColoring();
         if(variableNode.childrenCount > 0)
         {
            if(_SafeStr_5943)
            {
               initSublist();
            }
            else
            {
               removeSublist();
            }
         }
      }
      
      private function initSublist() : void
      {
         _SafeStr_7141 = new VariableNodeListView(_picker,variableNode.children,_window.width);
         var _loc4_:_SafeCls_1828 = _SafeStr_7141.window;
         var _loc5_:_SafeCls_1828 = _picker.expandedView.window;
         _loc5_.addChild(_loc4_);
         var _loc6_:Point = new Point();
         window.getGlobalPosition(_loc6_);
         var _loc2_:Point = new Point();
         _loc5_.getGlobalPosition(_loc2_);
         _loc4_.x = _loc6_.x - _loc2_.x + _window.width + _parent.scrollbarWidth;
         _loc4_.y = _loc6_.y - _loc2_.y;
         var _loc3_:_SafeCls_1829 = _loc4_.desktop;
         var _loc1_:Rectangle = new Rectangle();
         _loc4_.getGlobalRectangle(_loc1_);
         if(_loc1_.bottom > _loc3_.bottom)
         {
            _loc4_.offset(0,_loc3_.bottom - _loc1_.bottom);
            if(_loc4_.y < 0)
            {
               _loc4_.y = 0;
            }
         }
      }
      
      private function removeSublist() : void
      {
         if(_SafeStr_7141 == null)
         {
            return;
         }
         (_window.parent as _SafeCls_1828).removeChild(_SafeStr_7141.window);
         _SafeStr_7141.dispose();
      }
      
      public function get variableNode() : VariableNode
      {
         return _variableNode;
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
         removeSublist();
         _window.removeEventListener("WME_CLICK",onClick);
         _window.removeEventListener("WME_OVER",onOver);
         _picker.roomEvents.variablePickerHelper.releaseNodeView(_style,_window);
         _picker = null;
         _window = null;
         _style = null;
         _variableNode = null;
         _SafeStr_6665 = 0;
         _SafeStr_5943 = false;
         _parent = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get icon() : IIconWindow
      {
         return _window.findChildByName("right_triangle_icon") as IIconWindow;
      }
      
      private function get nodeName() : ITextWindow
      {
         return _window.findChildByName("node_name") as ITextWindow;
      }
      
      private function get sublistWrapper() : _SafeCls_1828
      {
         return _window.findChildByName("sublist_wrapper") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6665 = "_-M29"
 * @identifier _SafeStr_7141 = "_-F23"
 * @identifier _SafeStr_8126 = "_-l1g"
 * @identifier _SafeStr_8291 = "_-Ww"
 */
