package com.sulake.habbo.inventory.wired_trading.requirements.offerings
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.inventory.wired_trading.requirements.WiredTradeRequirementsModel;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class OfferingRequirementsView implements _SafeCls_47
   {
      
      public static var TYPE_GIVE:int = 0;
      
      public static var TYPE_RECEIVE:int = 1;
      
      public static const RULE_VIEW_POOL:Vector.<OfferingRuleView> = new Vector.<OfferingRuleView>(0);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5281:WiredTradeRequirementsModel;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5582:int;
      
      private var _SafeStr_6319:int;
      
      private var _SafeStr_6804:_SafeCls_1828;
      
      private var _rules:Vector.<TradeRequirementRule>;
      
      private var _text:String;
      
      private var _canMinimalizeWidth:Boolean;
      
      private var _SafeStr_4942:_SafeCls_1728;
      
      private var _SafeStr_5228:Vector.<OfferingRuleView>;
      
      public function OfferingRequirementsView(param1:_SafeCls_1828)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_6804 = rulesList.removeListItemAt(0) as _SafeCls_1828;
      }
      
      private static function claimRuleView(param1:_SafeCls_1828) : OfferingRuleView
      {
         var _loc2_:OfferingRuleView = null;
         if(RULE_VIEW_POOL.length > 0)
         {
            _loc2_ = RULE_VIEW_POOL.pop();
         }
         else
         {
            _loc2_ = new OfferingRuleView(param1);
         }
         return _loc2_;
      }
      
      private static function releaseRuleView(param1:OfferingRuleView) : void
      {
         param1.recycle();
         RULE_VIEW_POOL.push(param1);
      }
      
      public function initialize(param1:WiredTradeRequirementsModel, param2:int, param3:Vector.<TradeRequirementRule>, param4:String, param5:int) : void
      {
         var _loc7_:int = 0;
         var _loc8_:TradeRequirementRule = null;
         var _loc6_:OfferingRuleView = null;
         _SafeStr_5281 = param1;
         _SafeStr_5582 = param2;
         _rules = param3;
         _text = param4;
         _SafeStr_6319 = param5;
         _SafeStr_5228 = new Vector.<OfferingRuleView>();
         if(param3 != null)
         {
            _loc7_ = 0;
            while(_loc7_ < param3.length)
            {
               _loc8_ = param3[_loc7_];
               _loc6_ = claimRuleView(_SafeStr_6804);
               _loc6_.initialize(param1,this,_loc8_,_loc7_);
               _SafeStr_5228.push(_loc6_);
               _loc7_ += 1;
            }
         }
         initializeUI();
      }
      
      public function recycle() : void
      {
         _SafeStr_5281 = null;
         _SafeStr_5582 = 0;
         _rules = null;
         _text = null;
         _SafeStr_6319 = 0;
         for each(var _loc1_ in _SafeStr_5228)
         {
            if(_loc1_.window.parent != null)
            {
               (_loc1_.window.parent as _SafeCls_1828).removeChild(_loc1_.window);
            }
            releaseRuleView(_loc1_);
         }
         _SafeStr_5228 = null;
         rulesList.removeListItems();
      }
      
      private function initializeUI() : void
      {
         rulesList.visible = false;
         customText.visible = false;
         anyAllText.visible = false;
         anyCoinsText.visible = false;
         anyFurniText.visible = false;
         _canMinimalizeWidth = false;
         _SafeStr_4942 = null;
         if(_SafeStr_5582 != TradeRequirement._SafeStr_7942 && _SafeStr_6319 == TYPE_GIVE)
         {
            if(_SafeStr_5582 == TradeRequirement._SafeStr_10197)
            {
               anyCoinsText.visible = true;
               _SafeStr_4942 = anyCoinsText;
            }
            else if(_SafeStr_5582 == TradeRequirement._SafeStr_10181)
            {
               anyFurniText.visible = true;
               _SafeStr_4942 = anyFurniText;
            }
            else if(_SafeStr_5582 == TradeRequirement._SafeStr_10180)
            {
               anyAllText.visible = true;
               _SafeStr_4942 = anyAllText;
            }
         }
         else
         {
            if(_rules != null && _rules.length > 0)
            {
               rulesList.visible = true;
               _SafeStr_4942 = rulesList;
               for each(var _loc1_ in _SafeStr_5228)
               {
                  rulesList.addListItem(_loc1_.window);
               }
               _canMinimalizeWidth = true;
               for each(var _loc2_ in _rules)
               {
                  if(_loc2_.nodes.length != 1)
                  {
                     _canMinimalizeWidth = false;
                     break;
                  }
               }
            }
            if(!rulesList.visible && _text != null && _text.length > 0)
            {
               customText.visible = true;
               customText.text = _text;
               _SafeStr_4942 = customText;
               if(customText.textWidth <= 100)
               {
                  _canMinimalizeWidth = true;
               }
            }
         }
         title.text = _SafeStr_6319 == TYPE_GIVE ? localization.getLocalization("inventory.wired_trading.requirements.offering") : localization.getLocalization("inventory.wired_trading.requirements.receiving");
         centerActiveElement();
      }
      
      public function get canMinimalizeWidth() : Boolean
      {
         return _canMinimalizeWidth;
      }
      
      public function get minBorderHeight() : int
      {
         if(_SafeStr_4942 == null)
         {
            return 0;
         }
         return _SafeStr_4942.height;
      }
      
      public function centerActiveElement() : void
      {
         if(_SafeStr_4942 == null)
         {
            return;
         }
         _SafeStr_4942.y = requirementsBorder.height / 2 - _SafeStr_4942.height / 2;
         if(_SafeStr_5582 == TradeRequirement._SafeStr_7942 && _SafeStr_5228 != null && _SafeStr_5228.length == 1)
         {
            _SafeStr_5228[0].center(requirementsBorder.width - rulesList.x * 2);
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _SafeStr_5281.tradingModel.localization;
      }
      
      public function get tradeRequirementsModel() : WiredTradeRequirementsModel
      {
         return _SafeStr_5281;
      }
      
      public function get requirementTemplate() : _SafeCls_1828
      {
         return _SafeStr_6804;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         rulesList.removeListItems();
         for each(var _loc1_ in _SafeStr_5228)
         {
            releaseRuleView(_loc1_);
         }
         _SafeStr_5228 = null;
         _SafeStr_5281 = null;
         _window.dispose();
         _window = null;
         _SafeStr_5582 = 0;
         _SafeStr_6804.dispose();
         _SafeStr_6804 = null;
         _rules = null;
         _text = null;
         _SafeStr_6319 = 0;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get title() : ITextWindow
      {
         return _window.findChildByName("offerings_title") as ITextWindow;
      }
      
      private function get requirementsBorder() : _SafeCls_2254
      {
         return _window.findChildByName("requirements_definition") as _SafeCls_2254;
      }
      
      private function get rulesList() : IItemListWindow
      {
         return _window.findChildByName("rules_list") as IItemListWindow;
      }
      
      private function get customText() : ITextWindow
      {
         return _window.findChildByName("custom_text") as ITextWindow;
      }
      
      private function get anyFurniText() : ITextWindow
      {
         return _window.findChildByName("any_furni_text") as ITextWindow;
      }
      
      private function get anyCoinsText() : ITextWindow
      {
         return _window.findChildByName("any_coins_text") as ITextWindow;
      }
      
      private function get anyAllText() : ITextWindow
      {
         return _window.findChildByName("any_all_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4942 = "_-H1"
 * @identifier _SafeStr_5228 = "_-42K"
 * @identifier _SafeStr_5281 = "_-MP"
 * @identifier _SafeStr_5582 = "_-V2R"
 * @identifier _SafeStr_6319 = "_-E2D"
 * @identifier _SafeStr_6804 = "_-H18"
 * @identifier _SafeStr_7942 = "_-XP"
 * @identifier _SafeStr_10180 = "_-d1M"
 * @identifier _SafeStr_10181 = "_-I21"
 * @identifier _SafeStr_10197 = "_-51T"
 */
