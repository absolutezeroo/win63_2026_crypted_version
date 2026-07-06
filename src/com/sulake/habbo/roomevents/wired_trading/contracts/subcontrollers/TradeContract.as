package com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers
{
   import _SafePkg_2588._SafeCls_2587;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRulesDefinition;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.TradeRuleEditorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.TradeRuleListEditorPreset;
   import com.sulake.habbo.roomevents.wired_trading.contracts.WiredContractController;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.util.AbstractContract;
   
   public class TradeContract extends AbstractContract
   {
      
      private var _SafeStr_6532:TradeRuleListEditorPreset;
      
      private var _SafeStr_6433:TradeRuleEditorPreset;
      
      public function TradeContract(param1:WiredContractController, param2:PresetManager)
      {
         super(param1,param2);
         _SafeStr_6532 = param2.createRuleListEditorPreset(param1.addEditContractElement.onEdit,param1.addEditContractElement.onAdd);
         var _loc3_:SectionPreset = param2.createSection("${wiredcontracts.payment_requirements}",_SafeStr_6532);
         _SafeStr_6433 = param2.createRuleEditorPreset("${wiredcontracts.reward_rule}",param1.addEditContractElement.onEdit,param1.addEditContractElement.onAdd);
         var _loc4_:SectionPreset = param2.createSection("${wiredcontracts.reward_requirements}",_SafeStr_6433);
         framePreset = param2.createFramePreset([_loc3_,_loc4_,footerPreset],onCloseClicked);
         framePreset.resizeToWidth(262);
         framePreset.title = "${wiredcontracts.trade_contract.title}";
      }
      
      override protected function createNewDefinitionFromUI() : TradeRequirementRulesDefinition
      {
         return new TradeRequirementRulesDefinition(_SafeStr_6532.finalizeRules(),_SafeStr_6433.finalizeRule());
      }
      
      override public function show(param1:_SafeCls_2587) : void
      {
         if(param1.contractType != contractType() || param1.definition.youGiveRule == null || param1.definition.youGetRule == null)
         {
            return;
         }
         super.show(param1);
         _SafeStr_6532.rules = param1.definition.youGiveRule;
         _SafeStr_6433.rule = param1.definition.youGetRule;
         showFrame();
      }
      
      override public function contractType() : int
      {
         return 1;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6532 = null;
         _SafeStr_6433 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2587 = "_-5s"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_6433 = "_-51n"
 * @identifier _SafeStr_6532 = "_-F1Z"
 */
