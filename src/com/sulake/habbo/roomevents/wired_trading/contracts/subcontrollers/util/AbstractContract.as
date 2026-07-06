package com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers.util
{
   import _SafePkg_2588._SafeCls_2587;
   import com.sulake.core.communication.util.Short;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRulesDefinition;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_trading.AbstractUbuntuWiredUI;
   import com.sulake.habbo.roomevents.wired_trading.contracts.WiredContractController;
   import com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers._SafeCls_2710;
   
   public class AbstractContract extends AbstractUbuntuWiredUI implements _SafeCls_2710
   {
      
      private var _SafeStr_7829:int = -1;
      
      private var _SafeStr_5744:WiredContractController;
      
      public function AbstractContract(param1:WiredContractController, param2:PresetManager)
      {
         super(param1.roomEvents,param2);
         _SafeStr_5744 = param1;
      }
      
      override protected function get isBoundToParentRect() : Boolean
      {
         return true;
      }
      
      public function get contractId() : int
      {
         return _SafeStr_7829;
      }
      
      public function set contractId(param1:int) : void
      {
         _SafeStr_7829 = param1;
      }
      
      protected function get parentController() : WiredContractController
      {
         return _SafeStr_5744;
      }
      
      override public function onSaveClicked() : void
      {
         parentController.saveContract(this);
      }
      
      override protected function hideFrame() : void
      {
         if(isShowing())
         {
            parentController.cacheWindowLocation(window);
            parentController.addEditContractElement.hide();
         }
         super.hideFrame();
      }
      
      public function show(param1:_SafeCls_2587) : void
      {
         contractId = param1.contractId;
         footerPreset.saveButtonDisabled = !roomEvents.wiredMenu.hasWritePermission;
      }
      
      protected function createNewDefinitionFromUI() : TradeRequirementRulesDefinition
      {
         return null;
      }
      
      public function addContentsToComposer(param1:Array) : void
      {
         param1.push(contractId);
         param1.push(new Short(contractType()));
         createNewDefinitionFromUI().addToComposer(param1);
      }
      
      public function contractType() : int
      {
         return 0;
      }
      
      public function validate() : String
      {
         return null;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_5744 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2587 = "_-5s"
 * @identifier _SafeCls_2710 = "_-X18"
 * @identifier _SafePkg_2588 = "_-w1q"
 * @identifier _SafeStr_5744 = "_-po"
 * @identifier _SafeStr_7829 = "_-3Z"
 */
