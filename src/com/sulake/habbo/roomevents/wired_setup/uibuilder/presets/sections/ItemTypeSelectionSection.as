package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.ChestItemIconPreviewerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.ItemTypeSelectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   
   public class ItemTypeSelectionSection extends AbstractSectionPreset
   {
      
      private var _SafeStr_5682:ItemTypeSelectionPreset;
      
      private var _SafeStr_6819:ChestItemIconPreviewerPreset;
      
      public function ItemTypeSelectionSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
         _SafeStr_5682 = param2.createItemTypeSelectionPreset();
         _SafeStr_6819 = param2.createChestItemIconPreviewerPreset();
         var _loc4_:SectionParam = new SectionParam();
         _loc4_.addHeaderOption(_SafeStr_6819.floatVertically());
         initializeSection("${wiredcontracts.element.itemtype.selection}",_SafeStr_5682,_loc4_);
         _SafeStr_5682.addListener(onChangeItemType);
      }
      
      private function onChangeItemType(param1:ChestItemType) : void
      {
         _SafeStr_6819.item = param1;
      }
      
      public function get selectedItem() : ChestItemType
      {
         return _SafeStr_5682.selectedItem;
      }
      
      public function get furniDataForSelectedItem() : _SafeCls_2302
      {
         return _SafeStr_5682.furniDataForSelectedItem;
      }
      
      public function resetInteractions() : void
      {
         return _SafeStr_5682.resetInteractions();
      }
      
      public function set selectedItem(param1:ChestItemType) : void
      {
         _SafeStr_5682.selectedItem = param1;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_5682 = null;
         _SafeStr_6819 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_5682 = "_-TH"
 * @identifier _SafeStr_6819 = "_-V1S"
 */
