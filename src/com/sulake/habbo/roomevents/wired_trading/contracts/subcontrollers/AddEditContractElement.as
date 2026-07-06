package com.sulake.habbo.roomevents.wired_trading.contracts.subcontrollers
{
   import _SafePkg_4037.TradeRequirementNode;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.HorizontalSectionListPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.TradeRuleEditorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ItemTypeSelectionSection;
   import com.sulake.habbo.roomevents.wired_trading.AbstractUbuntuWiredUI;
   import com.sulake.habbo.roomevents.wired_trading.contracts.WiredContractController;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   
   public class AddEditContractElement extends AbstractUbuntuWiredUI
   {
      
      public static const MAX_COINS:int = 100000;
      
      public static const MAX_FURNI:int = 500;
      
      private var _SafeStr_5744:WiredContractController;
      
      private var _SafeStr_5650:RadioGroupPreset;
      
      private var _SafeStr_5940:NumberInputPreset;
      
      private var _SafeStr_5433:ItemTypeSelectionSection;
      
      private var _isEditMode:Boolean = false;
      
      private var _SafeStr_5667:TradeRuleEditorPreset;
      
      private var _SafeStr_6571:int = -1;
      
      public function AddEditContractElement(param1:WiredContractController, param2:PresetManager)
      {
         super(param1.roomEvents,param2);
         _SafeStr_5744 = param1;
         _SafeStr_5650 = param2.createRadioGroup([new RadioButtonParam(0,"${wiredcontracts.element.type.0}"),new RadioButtonParam(1,"${wiredcontracts.element.type.1}")],onElementTypeChange);
         var _loc4_:SectionPreset = param2.createSection("${wiredcontracts.element.type}",_SafeStr_5650);
         _SafeStr_5940 = param2.createNumberInput(new NumberInputParam(1,1,100000,80));
         var _loc5_:SectionPreset = param2.createSection("${wiredcontracts.element.amount}",_SafeStr_5940);
         var _loc3_:HorizontalSectionListPreset = param2.createHorizontalSectionListPreset([_loc4_,_loc5_]);
         _SafeStr_5433 = param2.createItemTypeSelectionSection();
         framePreset = param2.createFramePreset([_loc3_,_SafeStr_5433,footerPreset],onCloseClicked);
         framePreset.resizeToWidth(420);
      }
      
      override protected function get isRememberLocation() : Boolean
      {
         return true;
      }
      
      override protected function get isBoundToParentRect() : Boolean
      {
         return true;
      }
      
      override public function get xOffsetFromCenter() : int
      {
         return 375;
      }
      
      private function onElementTypeChange(param1:int) : void
      {
         _SafeStr_5433.disabled = param1 != TradeRequirementNode.TYPE_FURNI;
      }
      
      public function set isEditMode(param1:Boolean) : void
      {
         _isEditMode = param1;
         framePreset.title = _isEditMode ? "${wiredcontracts.edit_element.title}" : "${wiredcontracts.add_element.title}";
      }
      
      public function onEdit(param1:TradeRuleEditorPreset, param2:int, param3:TradeRequirementNode) : void
      {
         isEditMode = true;
         _SafeStr_5667 = param1;
         _SafeStr_6571 = param2;
         footerPreset.saveButtonDisabled = !roomEvents.wiredMenu.hasWritePermission;
         _SafeStr_5433.resetInteractions();
         _SafeStr_5433.selectedItem = param3.itemType;
         _SafeStr_5650.selected = param3.type;
         _SafeStr_5940.value = param3.amount;
         onElementTypeChange(param3.type);
         showFrame();
      }
      
      public function onAdd(param1:TradeRuleEditorPreset) : void
      {
         isEditMode = false;
         _SafeStr_5667 = param1;
         _SafeStr_6571 = -1;
         footerPreset.saveButtonDisabled = !roomEvents.wiredMenu.hasWritePermission;
         _SafeStr_5433.resetInteractions();
         _SafeStr_5433.selectedItem = null;
         _SafeStr_5650.selected = TradeRequirementNode.TYPE_COIN;
         _SafeStr_5940.value = 1;
         onElementTypeChange(TradeRequirementNode.TYPE_COIN);
         showFrame();
      }
      
      private function createNode() : TradeRequirementNode
      {
         return new TradeRequirementNode(_SafeStr_5650.selected,_SafeStr_5940.value,_SafeStr_5650.selected == TradeRequirementNode.TYPE_FURNI ? _SafeStr_5433.selectedItem : null);
      }
      
      override public function onSaveClicked() : void
      {
         var _loc1_:String = validate();
         if(_loc1_ != null)
         {
            roomEvents.windowManager.alert("${wiredfurni.error.title}",_loc1_,0,null);
            return;
         }
         if(_isEditMode)
         {
            _SafeStr_5667.updateNode(_SafeStr_6571,createNode());
         }
         else
         {
            _SafeStr_5667.addNode(createNode());
         }
         _SafeStr_5667 = null;
         _SafeStr_6571 = -1;
         hideFrame();
      }
      
      private function validate() : String
      {
         var _loc1_:_SafeCls_2302 = null;
         if(_SafeStr_5650.selected == TradeRequirementNode.TYPE_FURNI && _SafeStr_5940.value > 500)
         {
            return localization.getLocalizationWithParams("wiredcontracts.element.too_many_items","","amount",500);
         }
         if(_SafeStr_5650.selected == TradeRequirementNode.TYPE_FURNI)
         {
            _loc1_ = _SafeStr_5433.furniDataForSelectedItem;
            if(_loc1_ == null || !_loc1_.tradeable)
            {
               return "${wiredcontracts.element.item_not_allowed}";
            }
         }
         return null;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_5650 = null;
         _SafeStr_5940 = null;
         _SafeStr_5433 = null;
         _SafeStr_5667 = null;
         _SafeStr_5744 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_5433 = "_-C16"
 * @identifier _SafeStr_5650 = "_-31v"
 * @identifier _SafeStr_5667 = "_-Lv"
 * @identifier _SafeStr_5744 = "_-po"
 * @identifier _SafeStr_5940 = "_-CZ"
 * @identifier _SafeStr_6571 = "_-92T"
 */
