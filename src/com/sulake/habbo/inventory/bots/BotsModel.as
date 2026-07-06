package com.sulake.habbo.inventory.bots
{
   import _SafePkg_2456._SafeCls_2455;
   import _SafePkg_2136._SafeCls_3369;
   import _SafePkg_3095._SafeCls_3143;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.Event;
   
   public class BotsModel implements IInventoryModel
   {
      
      private var _SafeStr_4593:HabboInventory;
      
      private var _SafeStr_4550:BotsView;
      
      private var _assets:_SafeCls_76;
      
      private var _communication:_SafeCls_73;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _items:_SafeCls_481;
      
      private var _SafeStr_7251:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8992:Boolean;
      
      public function BotsModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:IRoomEngine, param6:IHabboCatalog, param7:_SafeCls_581)
      {
         super();
         _SafeStr_4593 = param1;
         _assets = param4;
         _communication = param3;
         _roomEngine = param5;
         _roomEngine.events.addEventListener("REOE_PLACED",onObjectPlaced);
         _catalog = param6;
         _items = new _SafeCls_481();
         _SafeStr_4550 = new BotsView(this,param2,param4,param5,param7);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4550)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
            if(_roomEngine)
            {
               if(_roomEngine.events)
               {
                  _roomEngine.events.removeEventListener("REOE_PLACED",onObjectPlaced);
               }
               _roomEngine = null;
            }
            if(_items)
            {
               _items.dispose();
               _items = null;
            }
            _SafeStr_4593 = null;
            _catalog = null;
            _assets = null;
            _communication = null;
            _disposed = true;
         }
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_4593;
      }
      
      public function isListInitialized() : Boolean
      {
         return _SafeStr_8992;
      }
      
      public function setListInitialized() : void
      {
         _SafeStr_8992 = true;
         _SafeStr_4550.updateState();
      }
      
      public function requestInventory() : void
      {
         if(_communication == null)
         {
            return;
         }
         var _loc1_:IConnection = _communication.connection;
         if(_loc1_ == null)
         {
            return;
         }
         _loc1_.send(new _SafeCls_2455());
      }
      
      public function get items() : _SafeCls_481
      {
         return _items;
      }
      
      public function addItem(param1:_SafeCls_3143) : void
      {
         if(_items.add(param1.id,param1))
         {
            _SafeStr_4550.addItem(param1);
         }
         _SafeStr_4550.updateState();
      }
      
      public function updateItems(param1:_SafeCls_481) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.getKeys();
         var _loc4_:Array = _items.getKeys();
         for each(_loc3_ in _loc4_)
         {
            if(_loc2_.indexOf(_loc3_) == -1)
            {
               _items.remove(_loc3_);
               _SafeStr_4550.removeItem(_loc3_);
            }
         }
         for each(_loc3_ in _loc2_)
         {
            if(_loc4_.indexOf(_loc3_) == -1)
            {
               _items.add(_loc3_,param1.getValue(_loc3_));
               _SafeStr_4550.addItem(param1.getValue(_loc3_));
            }
         }
      }
      
      public function removeItem(param1:int) : void
      {
         _items.remove(param1);
         _SafeStr_4550.removeItem(param1);
         _SafeStr_4550.updateState();
      }
      
      public function requestInitialization() : void
      {
         requestInventory();
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "bots" && _SafeStr_4593.isVisible)
         {
            _SafeStr_4593.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_BOTS"));
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _SafeStr_4550.getWindowContainer();
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_4550.isVisible)
         {
            resetUnseenItems();
         }
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function placeItemToRoom(param1:int, param2:Boolean = false) : Boolean
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_3143 = getItemById(param1);
         if(_loc3_ == null)
         {
            return false;
         }
         if(!_SafeStr_4593.roomSession.areBotsAllowed)
         {
            return false;
         }
         if(_SafeStr_4593.roomSession.isRoomOwner)
         {
            _loc4_ = _loc3_.id * -1;
            _SafeStr_7251 = _roomEngine.initializeRoomObjectInsert("inventory",_loc4_,100,4,_loc3_.figure);
            _SafeStr_4593.closeView();
            return _SafeStr_7251;
         }
         if(!param2)
         {
            _communication.connection.send(new _SafeCls_3369(_loc3_.id,0,0));
         }
         return true;
      }
      
      public function updateView() : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         _SafeStr_4550.update();
      }
      
      private function getItemById(param1:int) : _SafeCls_3143
      {
         for each(var _loc2_ in _items)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function onObjectPlaced(param1:Event) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_7251 && param1.type == "REOE_PLACED")
         {
            _SafeStr_4593.showView();
            _SafeStr_7251 = false;
         }
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_4593.roomSession;
      }
      
      public function resetUnseenItems() : void
      {
         _SafeStr_4593.unseenItemTracker.resetCategory(5);
         _SafeStr_4593.updateUnseenItemCounts();
         _SafeStr_4550.update();
      }
      
      public function isUnseen(param1:int) : Boolean
      {
         return _SafeStr_4593.unseenItemTracker.isUnseen(5,param1);
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeStr_4550.selectById(int(param1));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2455 = "_-mX"
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafeCls_3369 = "_-a1Q"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafePkg_2456 = "_-510"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_7251 = "_-82G"
 * @identifier _SafeStr_8992 = "_-X8"
 */
