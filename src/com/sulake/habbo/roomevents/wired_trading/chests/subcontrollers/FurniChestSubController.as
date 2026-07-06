package com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers
{
   import _SafePkg_2417._SafeCls_2416;
   import _SafePkg_2478._SafeCls_3379;
   import _SafePkg_2478._SafeCls_2672;
   import _SafePkg_3188.ChestItemType;
   import _SafePkg_3188.ChestStorage;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_4449;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_4239;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestController;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_4300;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_2149;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views.FurniChestView;
   import flash.utils.Dictionary;
   
   public class FurniChestSubController extends AbstractChestSubController
   {
      
      private var _SafeStr_4550:FurniChestView;
      
      private var _storages:Vector.<ChestStorage>;
      
      public function FurniChestSubController(param1:_SafeCls_2149)
      {
         super(param1);
         _storages = new Vector.<ChestStorage>();
         addMessageEvent(new _SafeCls_3379(onItemsUpdated));
         addMessageEvent(new _SafeCls_2672(onItemsChunk));
         _SafeStr_4550 = new FurniChestView(this);
      }
      
      private function onItemsUpdated(param1:_SafeCls_3379) : void
      {
         var _loc3_:_SafeCls_4239 = param1.getParser();
         if(parentController.activeChestId != _loc3_.chestId || parentController.status != WiredChestController.STATUS_OPEN)
         {
            return;
         }
         var _loc8_:Dictionary = new Dictionary();
         for each(var _loc4_ in _loc3_.removedIds)
         {
            _loc8_[_loc4_] = true;
         }
         var _loc6_:Vector.<ChestStorage> = new Vector.<ChestStorage>();
         var _loc2_:Vector.<ChestStorage> = new Vector.<ChestStorage>();
         var _loc10_:Vector.<ChestStorage> = new Vector.<ChestStorage>();
         var _loc5_:Dictionary = new Dictionary();
         for each(var _loc9_ in _storages)
         {
            if(_loc9_.inventoryId in _loc8_)
            {
               _loc2_.push(_loc9_);
            }
            else
            {
               _loc6_.push(_loc9_);
               _loc5_[_loc9_.inventoryId] = true;
            }
         }
         for each(var _loc7_ in _loc3_.addedStorage)
         {
            if(!(_loc7_.inventoryId in _loc5_))
            {
               _loc10_.push(_loc7_);
               _loc6_.push(_loc7_);
               _loc5_[_loc7_.inventoryId] = true;
            }
         }
         _storages = _loc6_;
         _SafeStr_4550.itemsUpdated(_loc2_,_loc10_);
      }
      
      private function onItemsChunk(param1:_SafeCls_2672) : void
      {
         var _loc2_:_SafeCls_4449 = param1.getParser();
         var _loc3_:int = _loc2_.chestId;
         if(_loc2_.fragmentNo == 0)
         {
            if(parentController.requestedChestId != _loc3_)
            {
               return;
            }
            _SafeStr_4550.clear();
            _storages = new Vector.<ChestStorage>();
            parentController.setOpeningStatus(_loc3_);
         }
         for each(var _loc4_ in _loc2_.storageChunk)
         {
            _storages.push(_loc4_);
         }
         if(_loc2_.fragmentNo == _loc2_.totalFragments - 1)
         {
            parentController.setOpenStatus(_loc3_,this);
            _SafeStr_4550.itemsInitialize(_storages);
         }
      }
      
      public function withdrawItemsWithType(param1:ChestItemType, param2:int) : void
      {
         parentController.send(new _SafeCls_2416(viewingChestId,param1,param2));
      }
      
      public function viewLogsWithType(param1:ChestItemType) : void
      {
      }
      
      override public function get type() : int
      {
         return _SafeCls_4300.TYPE_FURNI;
      }
      
      override public function get title() : String
      {
         return localize("wiredchests.furni_chest");
      }
      
      override public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550.container;
      }
      
      override public function get isEmpty() : Boolean
      {
         return _storages.length == 0;
      }
      
      override public function get itemCount() : int
      {
         return _storages.length;
      }
      
      override public function clear() : void
      {
         _storages = new Vector.<ChestStorage>();
         _SafeStr_4550.clear();
         super.clear();
      }
      
      override public function updateUI() : void
      {
         _SafeStr_4550.updateUI();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4550.dispose();
         _SafeStr_4550 = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2149 = "_-iI"
 * @identifier _SafeCls_2416 = "_-jF"
 * @identifier _SafeCls_2672 = "_-jN"
 * @identifier _SafeCls_3379 = "_-dY"
 * @identifier _SafeCls_4239 = "_-js"
 * @identifier _SafeCls_4300 = "_-31T"
 * @identifier _SafeCls_4449 = "_-3q"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4550 = "_-X1r"
 */
