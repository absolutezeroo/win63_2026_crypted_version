package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRules;
   
   public class TradeRequirement
   {
      
      public static var _SafeStr_10197:int = 0;
      
      public static var _SafeStr_10181:int = 1;
      
      public static var _SafeStr_10180:int = 2;
      
      public static var _SafeStr_7942:int = 4;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_9104:String;
      
      private var _SafeStr_9965:String;
      
      private var _rules:TradeRequirementRules = null;
      
      public function TradeRequirement(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_9104 = param1.readString();
         _SafeStr_9965 = param1.readString();
         if(_SafeStr_4778 == _SafeStr_7942)
         {
            _rules = new TradeRequirementRules(param1);
         }
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get youGetText() : String
      {
         return _SafeStr_9104;
      }
      
      public function get layoutType() : String
      {
         return _SafeStr_9965;
      }
      
      public function get rules() : TradeRequirementRules
      {
         return _rules;
      }
      
      public function isPaymentOnly() : Boolean
      {
         if(_SafeStr_4778 == _SafeStr_7942)
         {
            return _rules.youGetRule == null || _rules.youGetRule.nodes.length == 0;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_7942 = "_-XP"
 * @identifier _SafeStr_9104 = "_-72n"
 * @identifier _SafeStr_9965 = "_-yn"
 * @identifier _SafeStr_10180 = "_-d1M"
 * @identifier _SafeStr_10181 = "_-I21"
 * @identifier _SafeStr_10197 = "_-51T"
 */
