package com.sulake.habbo.inventory.items
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.object.data._SafeCls_1944;
   import flash.display.BitmapData;
   
   public class CreditTradingItem extends GroupItem
   {
      
      private static const THUMB_WINDOW_LAYOUT:String = "inventory_thumb_credits_xml";
      
      private var _SafeStr_9198:int;
      
      private var _assets:_SafeCls_76;
      
      public function CreditTradingItem(param1:FurniModel, param2:_SafeCls_76, param3:IRoomEngine, param4:int)
      {
         var _loc5_:BitmapData = null;
         _SafeStr_9198 = param4;
         _assets = param2;
         _loc5_ = getItemIcon();
         super(param1,type,category,param3,false,new _SafeCls_1944(),extra,_loc5_,false,"center");
      }
      
      override public function dispose() : void
      {
         _assets = null;
         super.dispose();
      }
      
      public function getItemIcon() : BitmapData
      {
         if(!_assets)
         {
            return null;
         }
         var _loc1_:_SafeCls_1742 = _assets.getAssetByName("inventory_furni_icon_credits");
         return _loc1_ != null ? (_loc1_.content as BitmapData).clone() : null;
      }
      
      public function getItemTooltipText() : String
      {
         return "${purse_coins}";
      }
      
      public function getTotalCreditValue() : int
      {
         return _SafeStr_9198;
      }
      
      override public function get isGroupable() : Boolean
      {
         return true;
      }
      
      override public function getTotalCount() : int
      {
         return getTotalCreditValue();
      }
      
      override public function getUnlockedCount() : int
      {
         return getTotalCreditValue();
      }
      
      override protected function createWindow() : void
      {
         _window = _SafeStr_4570.createItemWindow("inventory_thumb_credits_xml");
      }
      
      override public function getMinimumItemsToShowCounter() : int
      {
         return 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1944 = "_-nk"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_9198 = "_-h1A"
 */
