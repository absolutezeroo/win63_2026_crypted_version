package com.sulake.habbo.roomevents.misc
{
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ItemTypeSelectionSection;
   import com.sulake.habbo.roomevents.wired_trading.AbstractUbuntuWiredUI;
   
   public class SelfDonationToolView extends AbstractUbuntuWiredUI
   {
      
      public static const MAX_AMOUNT:int = 500;
      
      private var _SafeStr_4593:SelfDonationTool;
      
      private var _SafeStr_5940:NumberInputPreset;
      
      private var _SafeStr_5433:ItemTypeSelectionSection;
      
      public function SelfDonationToolView(param1:SelfDonationTool, param2:PresetManager)
      {
         super(param1.roomEvents,param2);
         _SafeStr_4593 = param1;
         _SafeStr_5940 = param2.createNumberInput(new NumberInputParam(1,1,500,80));
         var _loc3_:SectionPreset = param2.createSection(localization.getLocalization("selfdonation.amount","Amount"),_SafeStr_5940);
         _SafeStr_5433 = param2.createItemTypeSelectionSection();
         footerPreset.saveButtonCaption = localization.getLocalization("selfdonation.donate","Donate");
         footerPreset.splitterVisible = true;
         var _loc4_:SimpleListViewPreset = param2.createSimpleListView(true,[_loc3_,_SafeStr_5433,footerPreset]);
         framePreset = param2.createFramePreset([_loc4_],onCloseClicked);
         framePreset.resizeToWidth(420);
         framePreset.title = localization.getLocalization("selfdonation.title","Sandbox donation tool");
      }
      
      override protected function get isBoundToParentRect() : Boolean
      {
         return true;
      }
      
      public function showTool() : void
      {
         _SafeStr_5940.value = 1;
         _SafeStr_5433.resetInteractions();
         showFrame();
      }
      
      override public function onSaveClicked() : void
      {
         _SafeStr_4593.onDonate(_SafeStr_5433.selectedItem,_SafeStr_5940.value);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4593 = null;
         _SafeStr_5940 = null;
         _SafeStr_5433 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5433 = "_-C16"
 * @identifier _SafeStr_5940 = "_-CZ"
 */
