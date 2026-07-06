package com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers
{
   import _SafePkg_4037.TradeRequirementNode;
   import _SafePkg_2588._SafeCls_2587;
   import com.sulake.core.communication.util.Short;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRulesDefinition;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextAreaParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextAreaPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.TradeRuleEditorPreset;
   import com.sulake.habbo.roomevents.wired_trading.contracts.WiredContractController;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.util.AbstractContract;
   
   public class RewardContract extends AbstractContract
   {
      
      private var _SafeStr_6433:TradeRuleEditorPreset;
      
      private var _SafeStr_7885:DropdownPreset;
      
      private var _SafeStr_8467:SectionPreset;
      
      private var _SafeStr_7642:TextAreaPreset;
      
      private var _showByDefault:CheckboxGroupPreset;
      
      public function RewardContract(param1:WiredContractController, param2:PresetManager)
      {
         super(param1,param2);
         _SafeStr_6433 = param2.createRuleEditorPreset("${wiredcontracts.reward_rule}",param1.addEditContractElement.onEdit,param1.addEditContractElement.onAdd,null,onRulesChange);
         var _loc4_:SectionPreset = param2.createSection("${wiredcontracts.reward_requirements}",_SafeStr_6433);
         _SafeStr_7642 = param2.createTextArea(new TextAreaParam(52,-1,3,-1,200,"","${wiredcontracts.reward_contract.reward_popup.text.tooltip}"));
         _showByDefault = param2.createCheckboxGroup([new CheckboxOptionParam("${wiredcontracts.reward_contract.reward_popup.show_by_default}")]);
         var _loc5_:SimpleListViewPreset = param2.createSimpleListView(true,[_SafeStr_7642,_showByDefault]);
         var _loc6_:SectionPreset = param2.createSection("${wiredcontracts.reward_contract.reward_popup}",_loc5_);
         var _loc3_:Vector.<ExpandableDropdownOption> = new <ExpandableDropdownOption>[new ExpandableDropdownOption(11,"${wiredfurni.params.earnings_category.11}"),new ExpandableDropdownOption(13,"${wiredfurni.params.earnings_category.13}")];
         _SafeStr_7885 = param2.createDropdown(new DropdownParam("${wiredcontracts.reward_contract.earnings_category}",_loc3_));
         _SafeStr_8467 = param2.createSection("${wiredcontracts.reward_contract.earnings_category}",_SafeStr_7885,SectionParam.COLLAPSED);
         framePreset = param2.createFramePreset([_loc4_,_loc6_,_SafeStr_8467,footerPreset],onCloseClicked);
         framePreset.resizeToWidth(262);
         framePreset.title = "${wiredcontracts.reward_contract.title}";
      }
      
      private function onRulesChange() : void
      {
         _SafeStr_8467.disabled = !hasCreditNode();
      }
      
      private function hasCreditNode() : Boolean
      {
         var _loc2_:TradeRequirementRule = _SafeStr_6433.finalizeRule();
         for each(var _loc1_ in _loc2_.nodes)
         {
            if(_loc1_.type == TradeRequirementNode.TYPE_COIN)
            {
               return true;
            }
         }
         return false;
      }
      
      override protected function createNewDefinitionFromUI() : TradeRequirementRulesDefinition
      {
         return new TradeRequirementRulesDefinition(null,_SafeStr_6433.finalizeRule());
      }
      
      override public function show(param1:_SafeCls_2587) : void
      {
         if(param1.contractType != contractType() || param1.definition.youGetRule == null)
         {
            return;
         }
         super.show(param1);
         _SafeStr_6433.rule = param1.definition.youGetRule;
         _showByDefault._SafeStr_4547(0).selected = param1.showDialog;
         _SafeStr_7885.selectedId = param1.rewardCategory;
         _SafeStr_7642.text = param1.rewardText;
         showFrame();
      }
      
      override public function addContentsToComposer(param1:Array) : void
      {
         super.addContentsToComposer(param1);
         param1.push(new Short(_SafeStr_7885.selectedId));
         param1.push(_showByDefault._SafeStr_4547(0).selected);
         param1.push(_SafeStr_7642.text);
      }
      
      override public function contractType() : int
      {
         return 2;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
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
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_6433 = "_-51n"
 * @identifier _SafeStr_7642 = "_-Po"
 * @identifier _SafeStr_7885 = "_-Q1n"
 * @identifier _SafeStr_8467 = "_-T2l"
 */
