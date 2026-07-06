package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.avatar.common.ISideContentView;
   
   public class WardrobeView implements ISideContentView
   {
      
      public static const SLOTS_PER_COL:int = 7;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4570:WardrobeModel;
      
      private var _SafeStr_5799:IItemListWindow;
      
      private var _SafeStr_6253:IItemListWindow;
      
      private var _SafeStr_7483:_SafeCls_1728;
      
      public function WardrobeView(param1:WardrobeModel)
      {
         var _loc4_:int = 0;
         var _loc3_:IItemListWindow = null;
         super();
         _SafeStr_4570 = param1;
         var _loc2_:XmlAsset = _SafeStr_4570.controller.manager.assets.getAssetByName("avatareditor_wardrobe_base") as XmlAsset;
         _window = _SafeStr_4570.controller.manager.windowManager.buildFromXML(_loc2_.content as XML) as _SafeCls_1828;
         _SafeStr_5799 = _window.findChildByName("slots_columns_list") as IItemListWindow;
         _SafeStr_6253 = _SafeStr_5799.findChildByName("slots_column_template") as IItemListWindow;
         _SafeStr_7483 = _SafeStr_6253.findChildByName("slot_template");
         _SafeStr_6253.removeListItems();
         _SafeStr_5799.removeListItems();
         var _loc5_:int = (param1.availableSlots + 7 - 1) / 7;
         _loc4_ = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = _SafeStr_6253.clone() as IItemListWindow;
            _SafeStr_5799.addListItem(_loc3_);
            _loc4_ += 1;
         }
         _window.visible = false;
      }
      
      public function get slotTemplate() : _SafeCls_1728
      {
         return _SafeStr_7483;
      }
      
      public function dispose() : void
      {
         _SafeStr_4570 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
            _SafeStr_5799 = null;
            _SafeStr_6253.dispose();
            _SafeStr_6253 = null;
            _SafeStr_7483.dispose();
            _SafeStr_7483 = null;
         }
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc2_:IItemListWindow = null;
         var _loc5_:WardrobeSlot = null;
         var _loc3_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_5799.numListItems)
         {
            _loc2_ = _SafeStr_5799.getListItemAt(_loc4_) as IItemListWindow;
            _loc2_.removeListItems();
            _loc4_ += 1;
         }
         var _loc1_:Array = _SafeStr_4570.slots;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.length)
         {
            _loc5_ = _loc1_[_loc3_];
            _loc4_ = _loc3_ / 7;
            _loc2_ = _SafeStr_5799.getListItemAt(_loc4_) as IItemListWindow;
            if(_loc2_)
            {
               _loc2_.addListItem(_loc5_.view);
               _loc5_.view.visible = true;
            }
            _loc3_++;
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _window;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5799 = "_-P1B"
 * @identifier _SafeStr_6253 = "_-G2m"
 * @identifier _SafeStr_7483 = "_-C2v"
 */
