package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class TradeRequirementRules
   {
      
      private var _SafeStr_6894:TradeRequirementRulesDefinition;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_8821:int = 1;
      
      private var _SafeStr_9679:int = 1;
      
      public function TradeRequirementRules(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_6894 = TradeRequirementRulesDefinition.readFromMessage(param1);
         _SafeStr_4778 = param1.readInteger();
         if(_SafeStr_4778 == _SafeCls_4486._SafeStr_10226)
         {
            _SafeStr_8821 = param1.readInteger();
         }
         else if(_SafeStr_4778 == _SafeCls_4486._SafeStr_8654)
         {
            _SafeStr_9679 = param1.readInteger();
         }
      }
      
      public function get youGiveRule() : Vector.<TradeRequirementRule>
      {
         return _SafeStr_6894.youGiveRule;
      }
      
      public function get youGetRule() : TradeRequirementRule
      {
         return _SafeStr_6894.youGetRule;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get multiplier() : int
      {
         return _SafeStr_8821;
      }
      
      public function get autoMultiplierMax() : int
      {
         return _SafeStr_9679;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4486 = "_-e7"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6894 = "_-9s"
 * @identifier _SafeStr_8654 = "_-514"
 * @identifier _SafeStr_8821 = "_-B1z"
 * @identifier _SafeStr_9679 = "_-K2Z"
 * @identifier _SafeStr_10226 = "_-P5"
 */
