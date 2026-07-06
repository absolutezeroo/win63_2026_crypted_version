package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts
{
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconButtonWindow;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TradeRuleEditorPreset extends WiredUIPreset
   {
      
      private static const NODE_VIEW_POOL_MAX_SIZE:int = 50;
      
      public static const MAX_NODES_IN_RULE:int = 5;
      
      public static const NODE_VIEW_POOL:_SafeCls_481 = new _SafeCls_481();
      
      private var _container:_SafeCls_1728;
      
      private var _SafeStr_7420:IRegionWindow;
      
      private var _SafeStr_5186:Vector.<TradeRuleNodeView>;
      
      private var _SafeStr_7310:Function;
      
      private var _SafeStr_7275:Function;
      
      private var _SafeStr_6777:Function;
      
      private var _SafeStr_7295:Function;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _SafeStr_6682:Boolean = false;
      
      public function TradeRuleEditorPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:Function, param6:Function, param7:Function = null, param8:Function = null)
      {
         super(param1,param2,param3);
         _container = param3.createTradeRequirementRule();
         _SafeStr_5186 = new Vector.<TradeRuleNodeView>();
         _SafeStr_7310 = param5;
         _SafeStr_7275 = param6;
         _SafeStr_6777 = param7;
         _SafeStr_7295 = param8;
         updateTitle(param4);
         var _loc9_:IItemGridWindow = itemGrid;
         _SafeStr_7420 = _loc9_.removeGridItemAt(0) as IRegionWindow;
         addMoreButton.addEventListener("WME_CLICK",onAddMoreClicked);
         _container.addEventListener("WME_OVER",onHover);
         _container.addEventListener("WME_OUT",onHoverEnd);
         closeRegion.addEventListener("WME_OVER",onCloseHover);
         closeRegion.addEventListener("WME_OUT",onCloseHoverEnd);
         closeRegion.addEventListener("WME_CLICK",onCloseClick);
         if(isOneLineMode)
         {
            _loc9_.setParamFlag(8388608,false);
         }
         updateCloseButtonVisibility();
      }
      
      protected function get isOneLineMode() : Boolean
      {
         return true;
      }
      
      protected function get showNodeCloseButton() : Boolean
      {
         return true;
      }
      
      public function set rule(param1:TradeRequirementRule) : void
      {
         removaAllNodes();
         for each(var _loc2_ in param1.nodes)
         {
            addNode(_loc2_);
         }
      }
      
      private function onAddMoreClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_7275 != null)
         {
            _SafeStr_7275(this);
         }
      }
      
      internal function editNode(param1:TradeRuleNodeView) : void
      {
         var _loc2_:int = itemGrid.getGridItemIndex(param1.window);
         if(_loc2_ == -1)
         {
            return;
         }
         var _loc3_:int = int(param1.uniqueID);
         if(_SafeStr_7310 != null)
         {
            _SafeStr_7310(this,_loc3_,param1.node);
         }
      }
      
      public function updateTitle(param1:String) : void
      {
         titleWindow.text = param1;
      }
      
      private function fireOnChange() : void
      {
         if(_SafeStr_7295 != null)
         {
            _SafeStr_7295();
         }
      }
      
      public function addNode(param1:TradeRequirementNode) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc3_:IItemGridWindow = itemGrid;
         var _loc2_:TradeRuleNodeView = createNodeView(param1.deepCopy(),showNodeCloseButton);
         _loc3_.addGridItemAt(_loc2_.window,_loc3_.numGridItems - 1);
         _SafeStr_5186.push(_loc2_);
         onNodeCountChange();
      }
      
      private function createNodeView(param1:TradeRequirementNode, param2:Boolean = true) : TradeRuleNodeView
      {
         var _loc3_:TradeRuleNodeView = null;
         var _loc4_:WiredStyle = _SafeStr_4572;
         if(!NODE_VIEW_POOL.hasKey(_loc4_.name))
         {
            NODE_VIEW_POOL.add(_loc4_.name,new Vector.<TradeRuleNodeView>());
         }
         var _loc5_:Vector.<TradeRuleNodeView> = NODE_VIEW_POOL.getValue(_loc4_.name);
         if(_loc5_.length > 0)
         {
            _loc3_ = _loc5_.pop();
         }
         else
         {
            _loc3_ = new TradeRuleNodeView(nodeTemplate);
         }
         _loc3_.initialize(this,param1,param2);
         return _loc3_;
      }
      
      private function releaseNodeView(param1:TradeRuleNodeView) : void
      {
         var _loc2_:WiredStyle = _SafeStr_4572;
         if(!NODE_VIEW_POOL.hasKey(_loc2_.name))
         {
            NODE_VIEW_POOL.add(_loc2_.name,new Vector.<TradeRuleNodeView>());
         }
         var _loc3_:Vector.<TradeRuleNodeView> = NODE_VIEW_POOL.getValue(_loc2_.name);
         if(_loc3_.length >= 50)
         {
            param1.dispose();
         }
         else
         {
            param1.release();
            _loc3_.push(param1);
         }
      }
      
      public function updateNode(param1:uint, param2:TradeRequirementNode) : void
      {
         if(disposed)
         {
            return;
         }
         var _loc3_:TradeRuleNodeView = getNodeViewByUniqueId(param1);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.node = param2;
         fireOnChange();
      }
      
      public function finalizeRule() : TradeRequirementRule
      {
         var _loc2_:Vector.<TradeRequirementNode> = new Vector.<TradeRequirementNode>();
         for each(var _loc1_ in _SafeStr_5186)
         {
            _loc2_.push(_loc1_.node);
         }
         return new TradeRequirementRule(_loc2_);
      }
      
      private function getNodeViewByUniqueId(param1:uint) : TradeRuleNodeView
      {
         for each(var _loc2_ in _SafeStr_5186)
         {
            if(_loc2_.uniqueID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      internal function removeNode(param1:TradeRuleNodeView) : void
      {
         var _loc2_:int = _SafeStr_5186.indexOf(param1);
         if(_loc2_ == -1)
         {
            return;
         }
         _SafeStr_5186.removeAt(_loc2_);
         itemGrid.removeGridItem(param1.window);
         releaseNodeView(param1);
         onNodeCountChange();
      }
      
      private function removaAllNodes() : void
      {
         if(addMoreButton != null)
         {
            while(itemGrid.numGridItems > 1)
            {
               itemGrid.removeGridItemAt(0);
            }
         }
         else
         {
            itemGrid.removeGridItems();
         }
         for each(var _loc1_ in _SafeStr_5186)
         {
            releaseNodeView(_loc1_);
         }
         _SafeStr_5186 = new Vector.<TradeRuleNodeView>();
         onNodeCountChange();
      }
      
      protected function onNodeCountChange() : void
      {
         itemGrid.rebuildGridStructure();
         if(addMoreButton != null)
         {
            if(isOneLineMode)
            {
               addMoreButton.visible = _SafeStr_5186.length < 5;
            }
            else
            {
               Util.disableSection(addMoreButton,_SafeStr_5186.length >= 5);
            }
         }
         fireOnChange();
      }
      
      private function onCloseClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6777 != null)
         {
            _SafeStr_6777(this);
         }
      }
      
      private function onHoverEnd(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = false;
         updateCloseButtonVisibility();
      }
      
      private function onHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_5943 = true;
         updateCloseButtonVisibility();
      }
      
      private function onCloseHoverEnd(param1:WindowMouseEvent) : void
      {
         _SafeStr_6682 = false;
         updateCloseButtonVisibility();
      }
      
      private function onCloseHover(param1:WindowMouseEvent) : void
      {
         _SafeStr_6682 = true;
         updateCloseButtonVisibility();
      }
      
      protected function updateCloseButtonVisibility() : void
      {
         closeRegion.visible = (_SafeStr_5943 || _SafeStr_6682) && _SafeStr_6777 != null;
      }
      
      internal function get nodeTemplate() : IRegionWindow
      {
         return _SafeStr_7420;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
      }
      
      override protected function get childPresets() : Array
      {
         return [];
      }
      
      override public function dispose() : void
      {
         removaAllNodes();
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_5186 = null;
         _SafeStr_7310 = null;
         _SafeStr_7275 = null;
         _SafeStr_6777 = null;
         _SafeStr_7420.dispose();
         _SafeStr_7420 = null;
         _container.dispose();
         _container = null;
      }
      
      protected function get itemGrid() : IItemGridWindow
      {
         return _container.findChildByName("grid") as IItemGridWindow;
      }
      
      protected function get titleWindow() : ITextWindow
      {
         return _container.findChildByName("title") as ITextWindow;
      }
      
      protected function get addMoreContainer() : _SafeCls_1828
      {
         return _container.findChildByName("add_more_container") as _SafeCls_1828;
      }
      
      protected function get addMoreButton() : IIconButtonWindow
      {
         return _container.findChildByName("add_more") as IIconButtonWindow;
      }
      
      protected function get closeRegion() : IRegionWindow
      {
         return _container.findChildByName("close_rule_region") as IRegionWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_5186 = "_-jS"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6682 = "_-q1P"
 * @identifier _SafeStr_6777 = "_-21H"
 * @identifier _SafeStr_7275 = "_-KV"
 * @identifier _SafeStr_7295 = "_-D2G"
 * @identifier _SafeStr_7310 = "_-Y1v"
 * @identifier _SafeStr_7420 = "_-82r"
 */
