package com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers
{
   import _SafePkg_2588._SafeCls_2587;
   import com.sulake.core.communication.util.Short;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRulesDefinition;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.TradeRuleListEditorPreset;
   import com.sulake.habbo.roomevents.wired_trading.contracts.WiredContractController;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.util.AbstractContract;
   
   public class PaymentContract extends AbstractContract
   {
      
      private static const LAYOUT_TYPES:Array = ["generic","games"];
      
      private var _SafeStr_6763:RadioGroupPreset;
      
      private var _SafeStr_6517:TextInputPreset;
      
      private var _SafeStr_6532:TradeRuleListEditorPreset;
      
      private var _SafeStr_8007:SectionPreset;
      
      private var _SafeStr_7730:DropdownPreset;
      
      public function PaymentContract(param1:WiredContractController, param2:PresetManager)
      {
         super(param1,param2);
         _SafeStr_6763 = param2.createRadioGroup([new RadioButtonParam(0,"${wiredcontracts.payment_contract.mode.0}"),new RadioButtonParam(1,"${wiredcontracts.payment_contract.mode.1}")],onPaymentModeChange);
         var _loc4_:SectionPreset = param2.createSection("${wiredcontracts.payment_contract.mode}",_SafeStr_6763);
         _SafeStr_6517 = param2.createTextInput(new TextInputParam("",60));
         var _loc5_:SectionPreset = param2.createSection("${wiredcontracts.payment_contract.receive_text}",_SafeStr_6517);
         _SafeStr_6532 = param2.createRuleListEditorPreset(param1.addEditContractElement.onEdit,param1.addEditContractElement.onAdd);
         _SafeStr_8007 = param2.createSection("${wiredcontracts.payment_requirements}",_SafeStr_6532);
         var _loc3_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc3_.push(new ExpandableDropdownOption(0,"${wiredcontracts.payment_contract.layout_type.0}"));
         _loc3_.push(new ExpandableDropdownOption(1,"${wiredcontracts.payment_contract.layout_type.1}"));
         _SafeStr_7730 = param2.createDropdown(new DropdownParam("${wiredcontracts.payment_contract.layout_type}",_loc3_));
         var _loc6_:SectionPreset = param2.createSection("${wiredcontracts.payment_contract.layout_type}",_SafeStr_7730,SectionParam.COLLAPSED);
         framePreset = param2.createFramePreset([_loc4_,_loc5_,_SafeStr_8007,_loc6_,footerPreset],onCloseClicked);
         framePreset.resizeToWidth(262);
         framePreset.title = "${wiredcontracts.payment_contract.title}";
      }
      
      private function onPaymentModeChange(param1:int) : void
      {
         _SafeStr_8007.disabled = param1 != 1;
      }
      
      override protected function createNewDefinitionFromUI() : TradeRequirementRulesDefinition
      {
         return new TradeRequirementRulesDefinition(_SafeStr_6532.finalizeRules(),null);
      }
      
      override public function show(param1:_SafeCls_2587) : void
      {
         if(param1.contractType != contractType() || param1.definition.youGiveRule == null)
         {
            return;
         }
         super.show(param1);
         _SafeStr_6763.selected = param1.paymentMode;
         _SafeStr_6517.text = param1.receiveText;
         _SafeStr_7730.selectedId = LAYOUT_TYPES.indexOf(param1.layoutType);
         _SafeStr_6532.rules = param1.definition.youGiveRule;
         onPaymentModeChange(param1.paymentMode);
         _SafeStr_8007.updateDisabledState();
         showFrame();
      }
      
      override public function addContentsToComposer(param1:Array) : void
      {
         super.addContentsToComposer(param1);
         param1.push(new Short(_SafeStr_6763.selected));
         param1.push(_SafeStr_6517.text);
         var _loc2_:int = _SafeStr_7730.selectedId;
         if(_loc2_ < 0 || _loc2_ >= LAYOUT_TYPES.length)
         {
            _loc2_ = 0;
         }
         param1.push(LAYOUT_TYPES[_loc2_]);
      }
      
      override public function contractType() : int
      {
         return 0;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6763 = null;
         _SafeStr_6517 = null;
         _SafeStr_6532 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2587 = "_-5s"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_6517 = "_-yf"
 * @identifier _SafeStr_6532 = "_-F1Z"
 * @identifier _SafeStr_6763 = "_-K1M"
 * @identifier _SafeStr_7730 = "_-aY"
 * @identifier _SafeStr_8007 = "_-j1r"
 */
