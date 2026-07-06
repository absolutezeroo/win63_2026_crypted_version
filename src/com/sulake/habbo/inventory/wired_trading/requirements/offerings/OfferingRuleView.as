package com.sulake.habbo.inventory.wired_trading.requirements.offerings
{
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.inventory.wired_trading.requirements.WiredTradeRequirementsModel;
   
   public class OfferingRuleView implements _SafeCls_47
   {
      
      public static var MAX_COLS:int = 2;
      
      public static const NODE_VIEW_POOL:Vector.<OfferingNodeView> = new Vector.<OfferingNodeView>(0);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5281:WiredTradeRequirementsModel;
      
      private var _SafeStr_6958:OfferingRequirementsView;
      
      private var _SafeStr_7479:TradeRequirementRule;
      
      private var _SafeStr_6665:int;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6590:IItemListWindow;
      
      private var _SafeStr_7420:IItemListWindow;
      
      private var _SafeStr_9734:int = 0;
      
      private var _nodes:Vector.<OfferingNodeView>;
      
      public function OfferingRuleView(param1:_SafeCls_1828)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_6590 = rows.removeListItemAt(0) as IItemListWindow;
         _SafeStr_7420 = _SafeStr_6590.removeListItemAt(0) as IItemListWindow;
         _SafeStr_9734 = rows.x;
      }
      
      private static function claimNodeView(param1:IItemListWindow) : OfferingNodeView
      {
         var _loc2_:OfferingNodeView = null;
         if(NODE_VIEW_POOL.length > 0)
         {
            _loc2_ = NODE_VIEW_POOL.pop();
         }
         else
         {
            _loc2_ = new OfferingNodeView(param1);
         }
         return _loc2_;
      }
      
      private static function releaseNodeView(param1:OfferingNodeView) : void
      {
         param1.recycle();
         NODE_VIEW_POOL.push(param1);
      }
      
      public function initialize(param1:WiredTradeRequirementsModel, param2:OfferingRequirementsView, param3:TradeRequirementRule, param4:int) : void
      {
         var _loc5_:TradeRequirementNode = null;
         var _loc6_:OfferingNodeView = null;
         _SafeStr_5281 = param1;
         _SafeStr_6958 = param2;
         _SafeStr_7479 = param3;
         _SafeStr_6665 = param4;
         _window.width = param2.window.width;
         _nodes = new Vector.<OfferingNodeView>();
         if(param3 != null && param3.nodes != null)
         {
            param4 = 0;
            while(param4 < param3.nodes.length)
            {
               _loc5_ = param3.nodes[param4];
               _loc6_ = claimNodeView(_SafeStr_7420);
               _loc6_.initialize(param1,this,_loc5_,param4);
               _nodes.push(_loc6_);
               param4 += 1;
            }
         }
         initializeUI();
      }
      
      public function recycle() : void
      {
         var _loc2_:IItemListWindow = null;
         _SafeStr_5281 = null;
         _SafeStr_6958 = null;
         _SafeStr_7479 = null;
         _SafeStr_6665 = 0;
         for each(var _loc1_ in _nodes)
         {
            if(_loc1_.window.parent != null)
            {
               _loc1_.window.parent = null;
            }
            releaseNodeView(_loc1_);
         }
         _nodes = null;
         while(rows.numListItems > 0)
         {
            _loc2_ = rows.removeListItemAt(0) as IItemListWindow;
            _loc2_.removeListItems();
            _loc2_.dispose();
         }
      }
      
      private function initializeUI() : void
      {
         rows.x = _SafeStr_9734;
         var _loc2_:IItemListWindow = null;
         for each(var _loc1_ in _nodes)
         {
            if(_loc2_ == null || _loc2_.numListItems >= MAX_COLS)
            {
               _loc2_ = _SafeStr_6590.clone() as IItemListWindow;
               rows.addListItem(_loc2_);
            }
            _loc2_.addListItem(_loc1_.window);
         }
         orText.visible = _SafeStr_6665 > 0;
         _window.height = rows.height;
      }
      
      public function center(param1:int) : void
      {
         rows.x = param1 / 2 - colsWidth / 2;
      }
      
      private function get colsWidth() : int
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_1728 = null;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < rows.numListItems)
         {
            _loc3_ = rows.getListItemAt(_loc2_);
            if(_loc3_.width > _loc1_)
            {
               _loc1_ = _loc3_.width;
            }
            _loc2_ += 1;
         }
         return _loc1_;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         rows.removeListItems();
         for each(var _loc1_ in _nodes)
         {
            releaseNodeView(_loc1_);
         }
         _nodes = null;
         _SafeStr_6590.dispose();
         _SafeStr_7420.dispose();
         _SafeStr_6590 = null;
         _SafeStr_7420 = null;
         _window.dispose();
         _window = null;
         _SafeStr_7479 = null;
         _SafeStr_6665 = 0;
         _SafeStr_6958 = null;
         _SafeStr_5281 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get orText() : ITextWindow
      {
         return _window.findChildByName("or_text") as ITextWindow;
      }
      
      private function get rows() : IItemListWindow
      {
         return _window.findChildByName("rule_nodes_rows") as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_5281 = "_-MP"
 * @identifier _SafeStr_6590 = "_-Kz"
 * @identifier _SafeStr_6665 = "_-M29"
 * @identifier _SafeStr_6958 = "_-M21"
 * @identifier _SafeStr_7420 = "_-82r"
 * @identifier _SafeStr_7479 = "_-tH"
 * @identifier _SafeStr_9734 = "_-K1u"
 */
