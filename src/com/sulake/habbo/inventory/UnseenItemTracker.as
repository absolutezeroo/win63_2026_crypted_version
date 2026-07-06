package com.sulake.habbo.inventory
{
   import _SafePkg_2010._SafeCls_2621;
   import _SafePkg_1810._SafeCls_2693;
   import _SafePkg_3364._SafeCls_3842;
   import _SafePkg_3364._SafeCls_3363;
   import com.sulake.core.utils._SafeCls_2279;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.enum._SafeCls_1779;
   import com.sulake.habbo.inventory.events.HabboUnseenItemsUpdatedEvent;
   import flash.events.IEventDispatcher;
   import flash.utils.Dictionary;
   
   public class UnseenItemTracker implements _SafeCls_1787
   {
      
      private var _communication:_SafeCls_73;
      
      private var _inventory:HabboInventory;
      
      private var _unseenItems:Dictionary;
      
      private var _SafeStr_5956:Dictionary;
      
      private var _SafeStr_4546:IEventDispatcher;
      
      public function UnseenItemTracker(param1:_SafeCls_73, param2:IEventDispatcher, param3:HabboInventory)
      {
         super();
         _communication = param1;
         _inventory = param3;
         _SafeStr_4546 = param2;
         _unseenItems = new Dictionary();
         _SafeStr_5956 = new Dictionary();
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2621(onUnseenItems));
      }
      
      public function dispose() : void
      {
         _communication = null;
         _unseenItems = null;
      }
      
      public function resetCategory(param1:int) : Boolean
      {
         if(getCount(param1) == 0)
         {
            return false;
         }
         delete _unseenItems[param1];
         delete _SafeStr_5956[param1];
         sendResetCategoryMessage(param1);
         sendUpdateEvent();
         return true;
      }
      
      public function resetItems(param1:int, param2:Array) : Boolean
      {
         if(getCount(param1) == 0)
         {
            return false;
         }
         var _loc4_:_SafeCls_2279 = _unseenItems[param1];
         for each(var _loc3_ in param2)
         {
            _loc4_.remove(_loc3_);
         }
         removeItemsFromMovedToTop(param1,param2);
         sendResetItemsMessage(param1,param2);
         sendUpdateEvent();
         return true;
      }
      
      public function resetCategoryIfEmpty(param1:int) : Boolean
      {
         if(getCount(param1) == 0)
         {
            delete _unseenItems[param1];
            delete _SafeStr_5956[param1];
            sendResetCategoryMessage(param1);
            sendUpdateEvent();
            return true;
         }
         return false;
      }
      
      public function isUnseen(param1:int, param2:int) : Boolean
      {
         var _loc3_:_SafeCls_2279 = null;
         if(_unseenItems[param1] != null)
         {
            _loc3_ = _unseenItems[param1];
            return _loc3_.contains(param2);
         }
         return false;
      }
      
      public function removeUnseen(param1:int, param2:int) : Boolean
      {
         var _loc3_:_SafeCls_2279 = null;
         if(_unseenItems[param1] != null)
         {
            _loc3_ = _unseenItems[param1];
            if(_loc3_.remove(param2))
            {
               removeItemsFromMovedToTop(param1,[param2]);
               sendUpdateEvent();
               return true;
            }
         }
         return false;
      }
      
      public function getIds(param1:int) : Array
      {
         if(_unseenItems[param1] != null)
         {
            return (_unseenItems[param1] as _SafeCls_2279).toArray();
         }
         return [];
      }
      
      public function getCount(param1:int) : int
      {
         if(_unseenItems[param1] != null)
         {
            return (_unseenItems[param1] as _SafeCls_2279).length;
         }
         return 0;
      }
      
      private function onUnseenItems(param1:_SafeCls_2621) : void
      {
         var _loc2_:Boolean = false;
         var _loc5_:Array = null;
         var _loc3_:_SafeCls_2693 = param1.getParser();
         for each(var _loc4_ in _loc3_.getCategories())
         {
            _loc5_ = _loc3_.getItemsByCategory(_loc4_);
            addItems(_loc4_,_loc5_);
            if(_SafeCls_1779.INVENTORY_CATEGORIES.indexOf(_loc4_) >= 0)
            {
               _loc2_ = true;
            }
         }
         onUnseenItemsUpdate();
      }
      
      public function setUnseenItem(param1:int, param2:int) : void
      {
         addItems(param1,[param2]);
         onUnseenItemsUpdate();
      }
      
      private function onUnseenItemsUpdate() : void
      {
         if(_inventory.isInitialized)
         {
            _inventory.updateUnseenItemCounts();
            _inventory.furniModel.updateUnseenItemsThumbs();
            _inventory.petsModel.updateView();
            _inventory.botsModel.updateView();
         }
         sendUpdateEvent();
      }
      
      private function sendUpdateEvent() : void
      {
         var _loc2_:int = 0;
         var _loc1_:HabboUnseenItemsUpdatedEvent = new HabboUnseenItemsUpdatedEvent();
         var _loc3_:Array = _SafeCls_1779.INVENTORY_CATEGORIES;
         for each(var _loc4_ in _loc3_)
         {
            _loc2_ = getCount(_loc4_);
            _loc1_.setCategoryCount(_loc4_,_loc2_);
            if(_SafeCls_1779.INVENTORY_CATEGORIES.indexOf(_loc4_) >= 0)
            {
               _loc1_.inventoryCount += _loc2_;
            }
         }
         _SafeStr_4546.dispatchEvent(_loc1_);
      }
      
      private function addItems(param1:int, param2:Array, param3:Dictionary = null) : void
      {
         var _loc4_:_SafeCls_2279 = null;
         if(param2 == null)
         {
            return;
         }
         if(param3 == null)
         {
            param3 = _unseenItems;
         }
         if(param3[param1] == null)
         {
            _loc4_ = new _SafeCls_2279();
            param3[param1] = _loc4_;
         }
         _loc4_ = param3[param1];
         for each(var _loc5_ in param2)
         {
            _loc4_.add(_loc5_);
         }
      }
      
      private function sendResetCategoryMessage(param1:int) : void
      {
         _communication.connection.send(new _SafeCls_3363(param1));
      }
      
      private function sendResetItemsMessage(param1:int, param2:Array) : void
      {
         _communication.connection.send(new _SafeCls_3842(param1,param2));
      }
      
      private function removeItemsFromMovedToTop(param1:int, param2:Array) : void
      {
         if(_SafeStr_5956[param1] == null || param2 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_2279 = _SafeStr_5956[param1];
         for each(var _loc3_ in param2)
         {
            _loc4_.remove(_loc3_);
         }
      }
      
      public function setUnseenItemMovedToTop(param1:int, param2:Array) : void
      {
         addItems(param1,param2,_SafeStr_5956);
      }
      
      public function isUnseenItemMovedToTop(param1:int, param2:int) : Boolean
      {
         var _loc3_:_SafeCls_2279 = null;
         if(_SafeStr_5956[param1] != null)
         {
            _loc3_ = _SafeStr_5956[param1];
            return _loc3_.contains(param2);
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_1779 = "_-b29"
 * @identifier _SafeCls_1787 = "_-dD"
 * @identifier _SafeCls_2279 = "_-a2J"
 * @identifier _SafeCls_2621 = "_-If"
 * @identifier _SafeCls_2693 = "_-61y"
 * @identifier _SafeCls_3363 = "_-J2Q"
 * @identifier _SafeCls_3842 = "_-Br"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafePkg_3364 = "_-cm"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_5956 = "_-I1z"
 */
