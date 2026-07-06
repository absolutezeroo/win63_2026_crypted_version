package com.sulake.habbo.inventory.recycler
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class RecyclerModel implements IInventoryModel
   {
      
      public static const STATE_READY:uint = 0;
      
      public static const STATE_ACTIVE:uint = 1;
      
      private var _inventory:HabboInventory;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_73;
      
      private var _localization:_SafeCls_85;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5444:Boolean = false;
      
      private var _SafeStr_4597:uint = 0;
      
      private var _itemList:_SafeCls_481;
      
      public function RecyclerModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:IRoomEngine, param6:_SafeCls_85)
      {
         super();
         _inventory = param1;
         _communication = param3;
         _SafeStr_5517 = param4;
         _roomEngine = param5;
         _localization = param6;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_4597 == 1;
      }
      
      public function get state() : uint
      {
         return _SafeStr_4597;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set state(param1:uint) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _inventory = null;
            _communication = null;
            _SafeStr_5517 = null;
            _roomEngine = null;
            _localization = null;
            _disposed = true;
         }
         stopRecycler();
      }
      
      public function startRecycler() : void
      {
         if(_inventory == null || _inventory.furniModel == null)
         {
            return;
         }
         _SafeStr_4597 = 1;
         _itemList = new _SafeCls_481();
         _inventory.furniModel.showRecyclable(true);
      }
      
      public function stopRecycler() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         if(_itemList == null || _inventory == null || _inventory.furniModel == null)
         {
            return;
         }
         _SafeStr_4597 = 0;
         _inventory.furniModel.showRecyclable(false);
         _loc2_ = 0;
         while(_loc2_ < _itemList.length)
         {
            _loc1_ = _itemList.getKey(_loc2_);
            _inventory.furniModel.removeLockFrom(_loc1_);
            _loc2_++;
         }
         _itemList = null;
      }
      
      public function lockSelectedFurni() : int
      {
         if(_itemList == null || _inventory == null || _inventory.furniModel == null)
         {
            return 0;
         }
         var _loc1_:_SafeCls_2039 = _inventory.furniModel.requestSelectedFurniToRecycler();
         if(_loc1_ == null)
         {
            return 0;
         }
         if(_itemList.getValue(_loc1_.id) == null)
         {
            _itemList.add(_loc1_.id,_loc1_);
         }
         return _loc1_.id;
      }
      
      public function releaseFurni(param1:int) : Boolean
      {
         if(_itemList == null)
         {
            return true;
         }
         var _loc2_:_SafeCls_2039 = _itemList.getValue(param1);
         if(_loc2_ == null)
         {
            return false;
         }
         var _loc3_:FurniModel = _inventory.furniModel;
         if(_loc3_ == null)
         {
            return false;
         }
         _loc3_.removeLockFrom(param1);
         _itemList.remove(param1);
         return true;
      }
      
      public function getOwnItemsInRecycler() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         if(_itemList == null)
         {
            return [];
         }
         _loc2_ = 0;
         while(_loc2_ < _itemList.length)
         {
            _loc1_.push(_itemList.getKey(_loc2_));
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function closingInventoryView() : void
      {
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return null;
      }
      
      public function updateView() : void
      {
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_51.log("NOT SUPPORTED: MARKETPLACE SELECT BY ID");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_5517 = "_-A17"
 */
