package com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class TradeRequirementRulesDefinition
   {
      
      private var _SafeStr_5972:Vector.<TradeRequirementRule> = null;
      
      private var _SafeStr_6452:TradeRequirementRule = null;
      
      public function TradeRequirementRulesDefinition(param1:Vector.<TradeRequirementRule>, param2:TradeRequirementRule)
      {
         super();
         _SafeStr_5972 = param1;
         _SafeStr_6452 = param2;
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : TradeRequirementRulesDefinition
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Vector.<TradeRequirementRule> = null;
         var _loc5_:TradeRequirementRule = null;
         if(param1.readBoolean())
         {
            _loc2_ = new Vector.<TradeRequirementRule>();
            _loc3_ = param1.readInteger();
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_.push(TradeRequirementRule.readFromMessage(param1));
               _loc4_ += 1;
            }
         }
         if(param1.readBoolean())
         {
            _loc5_ = TradeRequirementRule.readFromMessage(param1);
         }
         return new TradeRequirementRulesDefinition(_loc2_,_loc5_);
      }
      
      public function get youGiveRule() : Vector.<TradeRequirementRule>
      {
         return _SafeStr_5972;
      }
      
      public function get youGetRule() : TradeRequirementRule
      {
         return _SafeStr_6452;
      }
      
      public function addToComposer(param1:Array) : void
      {
         param1.push(_SafeStr_5972 != null);
         if(_SafeStr_5972 != null)
         {
            param1.push(_SafeStr_5972.length as int);
            for each(var _loc2_ in _SafeStr_5972)
            {
               _loc2_.addToComposer(param1);
            }
         }
         param1.push(_SafeStr_6452 != null);
         if(_SafeStr_6452 != null)
         {
            _SafeStr_6452.addToComposer(param1);
         }
      }
      
      public function deepCopy() : TradeRequirementRulesDefinition
      {
         var _loc1_:Vector.<TradeRequirementRule> = null;
         var _loc3_:TradeRequirementRule = null;
         if(_SafeStr_5972 != null)
         {
            _loc1_ = new Vector.<TradeRequirementRule>();
            for each(var _loc2_ in _SafeStr_5972)
            {
               _loc1_.push(_loc2_.deepCopy());
            }
         }
         if(_SafeStr_6452 != null)
         {
            _loc3_ = _SafeStr_6452.deepCopy();
         }
         return new TradeRequirementRulesDefinition(_loc1_,_loc3_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5972 = "_-J9"
 * @identifier _SafeStr_6452 = "_-V7"
 */
