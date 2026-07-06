package com.sulake.habbo.inventory.wired_trading.requirements.offerings
{
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.inventory.wired_trading.requirements.WiredTradeRequirementsModel;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class OfferingNodeView implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5281:WiredTradeRequirementsModel;
      
      private var _SafeStr_6958:OfferingRuleView;
      
      private var _window:IItemListWindow;
      
      private var _ruleNode:TradeRequirementNode;
      
      private var _SafeStr_6665:int;
      
      public function OfferingNodeView(param1:IItemListWindow)
      {
         super();
         _window = param1.clone() as IItemListWindow;
      }
      
      public function initialize(param1:WiredTradeRequirementsModel, param2:OfferingRuleView, param3:TradeRequirementNode, param4:int) : void
      {
         _SafeStr_5281 = param1;
         _SafeStr_6958 = param2;
         _ruleNode = param3;
         _SafeStr_6665 = param4;
         initializeUI();
      }
      
      public function recycle() : void
      {
         _SafeStr_5281 = null;
         _SafeStr_6958 = null;
         _ruleNode = null;
         _SafeStr_6665 = 0;
      }
      
      private function initializeUI() : void
      {
         var _loc1_:_SafeCls_3194 = null;
         furniIcon.visible = _ruleNode.type == TradeRequirementNode.TYPE_FURNI;
         coinIcon.visible = _ruleNode.type == TradeRequirementNode.TYPE_COIN;
         andText.visible = _SafeStr_6665 > 0;
         amountText.visible = _ruleNode.amount > 1;
         if(_ruleNode.amount > 1)
         {
            amountText.text = _ruleNode.amount + "x";
         }
         if(_ruleNode.type == TradeRequirementNode.TYPE_FURNI)
         {
            _loc1_ = furniIcon.widget as _SafeCls_3194;
            _loc1_.productInfo = new ChestItemTypeRenderableWrapper(_ruleNode.itemType);
         }
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_5281 = null;
         _SafeStr_6958 = null;
         _window.dispose();
         _window = null;
         _ruleNode = null;
         _SafeStr_6665 = 0;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get andText() : ITextWindow
      {
         return _window.findChildByName("and_text") as ITextWindow;
      }
      
      private function get amountText() : ITextWindow
      {
         return _window.findChildByName("amount_text") as ITextWindow;
      }
      
      private function get ruleIcon() : _SafeCls_1828
      {
         return _window.findChildByName("rule_icon") as _SafeCls_1828;
      }
      
      private function get furniIcon() : _SafeCls_2270
      {
         return _window.findChildByName("furni_icon") as _SafeCls_2270;
      }
      
      private function get coinIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("coin_icon") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_5281 = "_-MP"
 * @identifier _SafeStr_6665 = "_-M29"
 * @identifier _SafeStr_6958 = "_-M21"
 */
