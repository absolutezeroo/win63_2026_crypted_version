package com.sulake.habbo.inventory.wired_trading.requirements
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.wired_trading.WiredTradingModel;
   
   public class WiredTradeRequirementsModel implements _SafeCls_47
   {
      
      private var _SafeStr_4561:WiredTradingModel;
      
      private var _SafeStr_4550:WiredTradeRequirementsView;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5380:TradeRequirementWrapper;
      
      public function WiredTradeRequirementsModel(param1:WiredTradingModel)
      {
         super();
         _SafeStr_4561 = param1;
         _SafeStr_4550 = new WiredTradeRequirementsView(this);
      }
      
      public function get tradingModel() : WiredTradingModel
      {
         return _SafeStr_4561;
      }
      
      public function setRequirements(param1:TradeRequirement, param2:Boolean) : void
      {
         _SafeStr_5380 = new TradeRequirementWrapper(param1);
         _SafeStr_4550.requirementsUpdated(param1,param2);
      }
      
      public function requirementsStateUpdated() : void
      {
         _SafeStr_4550.requirementsStateUpdated();
      }
      
      public function highlightRefresh() : void
      {
         _SafeStr_4550.highlightRefresh();
      }
      
      public function get requirement() : TradeRequirement
      {
         return _SafeStr_5380.requirements;
      }
      
      public function canOfferFurni(param1:GroupItem) : Boolean
      {
         if(_SafeStr_5380 == null)
         {
            return true;
         }
         if(param1.getTradeableCount(false) == 0)
         {
            return false;
         }
         if(_SafeStr_5380.type == TradeRequirement._SafeStr_10180)
         {
            return true;
         }
         if(_SafeStr_5380.type == TradeRequirement._SafeStr_10181)
         {
            return param1.className.indexOf("CF_") != 0;
         }
         if(_SafeStr_5380.type == TradeRequirement._SafeStr_10197)
         {
            return param1.className.indexOf("CF_") == 0;
         }
         if(_SafeStr_5380.type == TradeRequirement._SafeStr_7942)
         {
            if(param1.className.indexOf("CF_") == 0)
            {
               return _SafeStr_5380.canOfferCreditFurni();
            }
            return _SafeStr_5380.canOfferNormalFurni(param1);
         }
         return true;
      }
      
      public function get view() : WiredTradeRequirementsView
      {
         return _SafeStr_4550;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_4550.dispose();
         _SafeStr_4550 = null;
         _SafeStr_4561 = null;
         _SafeStr_5380 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4561 = "_-52e"
 * @identifier _SafeStr_5380 = "_-U2o"
 * @identifier _SafeStr_7942 = "_-XP"
 * @identifier _SafeStr_10180 = "_-d1M"
 * @identifier _SafeStr_10181 = "_-I21"
 * @identifier _SafeStr_10197 = "_-51T"
 */
