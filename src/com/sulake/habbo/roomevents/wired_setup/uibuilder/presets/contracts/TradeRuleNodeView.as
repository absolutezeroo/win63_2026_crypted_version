package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts
{
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views.ChestItemTypeRenderableWrapper;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class TradeRuleNodeView implements _SafeCls_47
   {
      
      private static var UNIQUE_ID_COUNTER:uint = 0;
      
      private var _SafeStr_6389:TradeRuleEditorPreset;
      
      private var _node:TradeRequirementNode;
      
      private var _window:IRegionWindow;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _SafeStr_6682:Boolean = false;
      
      private var _SafeStr_7796:Boolean;
      
      private var _SafeStr_9597:uint;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function TradeRuleNodeView(param1:IRegionWindow)
      {
         super();
         _SafeStr_9597 = UNIQUE_ID_COUNTER++;
         _window = param1.clone() as IRegionWindow;
         _window.addEventListener("WME_OVER",onHover);
         _window.addEventListener("WME_OUT",onHoverEnd);
         closeRegion.addEventListener("WME_OVER",onCloseHover);
         closeRegion.addEventListener("WME_OUT",onCloseHoverEnd);
         _window.addEventListener("WME_CLICK",onClick);
         closeRegion.addEventListener("WME_CLICK",onCloseClick);
      }
      
      public function initialize(param1:TradeRuleEditorPreset, param2:TradeRequirementNode, param3:Boolean = true) : void
      {
         _SafeStr_6389 = param1;
         _node = param2;
         _SafeStr_7796 = param3;
         _SafeStr_5943 = false;
         _SafeStr_6682 = false;
         Util.disableSection(_window,false);
         updateUI();
      }
      
      public function release() : void
      {
         _SafeStr_6389 = null;
         _node = null;
         _SafeStr_7796 = true;
      }
      
      private function onCloseClick(param1:WindowMouseEvent) : void
      {
         if(_node == null)
         {
            return;
         }
         _SafeStr_6389.removeNode(this);
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_node == null)
         {
            return;
         }
         _SafeStr_6389.editNode(this);
      }
      
      private function updateUI() : void
      {
         var _loc2_:ChestItemTypeRenderableWrapper = null;
         closeRegion.visible = _SafeStr_7796 && (_SafeStr_5943 || _SafeStr_6682);
         quantityAmount.text = String(_node.amount);
         quantityBorder.visible = _node.amount != 1 || _node.type == TradeRequirementNode.TYPE_COIN;
         var _loc1_:_SafeCls_3194 = iconWidget.widget as _SafeCls_3194;
         if(_node.type == TradeRequirementNode.TYPE_FURNI)
         {
            iconWidget.visible = true;
            _loc2_ = null;
            if(_node.itemType != null)
            {
               _loc2_ = new ChestItemTypeRenderableWrapper(_node.itemType);
            }
            _loc1_.productInfo = _loc2_;
            coinsIcon.visible = false;
         }
         else
         {
            iconWidget.visible = false;
            _loc1_.productInfo = null;
            coinsIcon.visible = true;
         }
      }
      
      private function onHoverEnd(param1:WindowMouseEvent) : void
      {
         if(_node == null)
         {
            return;
         }
         _SafeStr_5943 = false;
         updateUI();
      }
      
      private function onHover(param1:WindowMouseEvent) : void
      {
         if(_node == null)
         {
            return;
         }
         _SafeStr_5943 = true;
         updateUI();
      }
      
      private function onCloseHoverEnd(param1:WindowMouseEvent) : void
      {
         if(_node == null)
         {
            return;
         }
         _SafeStr_6682 = false;
         updateUI();
      }
      
      private function onCloseHover(param1:WindowMouseEvent) : void
      {
         if(_node == null)
         {
            return;
         }
         _SafeStr_6682 = true;
         updateUI();
      }
      
      public function get window() : IRegionWindow
      {
         return _window;
      }
      
      public function get node() : TradeRequirementNode
      {
         return _node;
      }
      
      public function set node(param1:TradeRequirementNode) : void
      {
         _node = param1;
         updateUI();
      }
      
      public function get uniqueID() : uint
      {
         return _SafeStr_9597;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_6389 = null;
         _node = null;
         _window.dispose();
         _window = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function get iconWidget() : _SafeCls_2270
      {
         return _window.findChildByName("element_icon_widget") as _SafeCls_2270;
      }
      
      private function get coinsIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("coins_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get quantityBorder() : _SafeCls_2254
      {
         return _window.findChildByName("quantity_border") as _SafeCls_2254;
      }
      
      private function get quantityAmount() : ITextWindow
      {
         return _window.findChildByName("quantity_amount") as ITextWindow;
      }
      
      private function get closeRegion() : IRegionWindow
      {
         return _window.findChildByName("close_region") as IRegionWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6389 = "_-P1i"
 * @identifier _SafeStr_6682 = "_-q1P"
 * @identifier _SafeStr_7796 = "_-Q2T"
 * @identifier _SafeStr_9597 = "_-52y"
 */
