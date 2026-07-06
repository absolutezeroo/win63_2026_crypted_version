package com.sulake.habbo.ui.handler
{
   import _SafePkg_3516._SafeCls_3515;
   import _SafePkg_2324._SafeCls_3850;
   import _SafePkg_2454._SafeCls_2453;
   import _SafePkg_2454._SafeCls_2803;
   import _SafePkg_2454._SafeCls_2944;
   import _SafePkg_2454._SafeCls_2758;
   import _SafePkg_2405._SafeCls_2440;
   import _SafePkg_2376._SafeCls_2381;
   import _SafePkg_2376._SafeCls_2375;
   import _SafePkg_2376._SafeCls_3391;
   import _SafePkg_2376._SafeCls_2897;
   import _SafePkg_2376._SafeCls_3392;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryFurniListParsedEvent;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   
   public class CraftingWidgetHandler implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_4549:CraftingWidget;
      
      private var _SafeStr_5844:RoomDesktop;
      
      private var _SafeStr_6400:IMessageEvent;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5691:int;
      
      private var _SafeStr_7471:Boolean;
      
      private var _SafeStr_6711:Boolean;
      
      private var _craftingInProgress:Boolean;
      
      private var _SafeStr_8229:_SafeCls_1908;
      
      private var _SafeStr_7062:String;
      
      public function CraftingWidgetHandler(param1:RoomDesktop)
      {
         super();
         _SafeStr_5844 = param1;
      }
      
      public function dispose() : void
      {
         removeMessageEvents();
         _SafeStr_4549 = null;
         _container = null;
         _SafeStr_5844 = null;
         _SafeStr_8229 = null;
         _SafeStr_7062 = null;
         _disposed = true;
      }
      
      private function addMessageEvents() : void
      {
         if(!_container || !_container.connection)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_2453(onCraftableProductsMessage));
         _messageEvents.push(new _SafeCls_2758(onCraftingRecipeMessage));
         _messageEvents.push(new _SafeCls_2803(onCraftingResultMessage));
         _messageEvents.push(new _SafeCls_2944(onCraftingRecipesAvailableMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _container.connection.addMessageEvent(_loc1_);
         }
      }
      
      private function removeMessageEvents() : void
      {
         if(!_container || !_container.connection || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _container.connection.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         removeInventoryUpdateEvent();
         if(_container.inventory && _container.inventory.events)
         {
            _container.inventory.events.removeEventListener("HFLPE_FURNI_LIST_PARSED",onFurniListParsed);
         }
         _messageEvents = null;
      }
      
      public function initializeData() : void
      {
         if(_SafeStr_7471)
         {
            return;
         }
         _SafeStr_7471 = true;
         if(_container.inventory.checkCategoryInitilization("furni"))
         {
            getCraftableProducts();
         }
      }
      
      private function onFurniListParsed(param1:HabboInventoryFurniListParsedEvent) : void
      {
         if(_SafeStr_7471 && param1.category == "furni")
         {
            getCraftableProducts();
         }
      }
      
      private function getCraftableProducts() : void
      {
         _container.connection.send(new _SafeCls_3391(_SafeStr_5691));
      }
      
      private function onCraftableProductsMessage(param1:_SafeCls_2453) : void
      {
         _SafeStr_7471 = false;
         if(!_SafeStr_4549)
         {
            return;
         }
         if(!param1.getParser().hasData())
         {
            _SafeStr_4549.hide();
            return;
         }
         _SafeStr_4549.showWidget();
         _SafeStr_4549.showCraftingCategories(param1.getParser().recipeProductItems,param1.getParser().usableInventoryFurniClasses,_container.roomEngine,_container.sessionDataManager);
         _SafeStr_6711 = false;
      }
      
      public function getCraftingRecipe(param1:String, param2:String) : void
      {
         _SafeStr_8229 = _container.sessionDataManager.getProductData(param2);
         _SafeStr_7062 = param1;
         _container.connection.send(new _SafeCls_3392(param1));
      }
      
      private function onCraftingRecipeMessage(param1:_SafeCls_2758) : void
      {
         _SafeStr_4549.showCraftingRecipe(param1.getParser().ingredients);
      }
      
      public function getCraftingRecipesAvailable(param1:Vector.<int>) : void
      {
         _container.connection.send(new _SafeCls_2375(_SafeStr_5691,param1));
      }
      
      private function onCraftingRecipesAvailableMessage(param1:_SafeCls_2944) : void
      {
         _SafeStr_4549.infoCtrl.craftingSecretRecipesAvailable(param1.getParser().count,param1.getParser().recipeComplete);
      }
      
      public function doCraftingWithRecipe() : void
      {
         if(!_SafeStr_8229 || !_SafeStr_7062)
         {
            return;
         }
         _SafeStr_4549.infoCtrl.setState(1000);
         registerForFurniListInvalidate();
         _container.connection.send(new _SafeCls_2381(_SafeStr_5691,_SafeStr_7062));
      }
      
      public function doCraftingWithMixer() : void
      {
         _SafeStr_4549.infoCtrl.setState(1000);
         var _loc1_:Vector.<int> = _SafeStr_4549.getSelectedIngredients();
         registerForFurniListInvalidate();
         _container.connection.send(new _SafeCls_2897(_SafeStr_5691,_loc1_));
      }
      
      private function onCraftingResultMessage(param1:_SafeCls_2803) : void
      {
         var _loc2_:_SafeCls_3515 = null;
         var _loc3_:_SafeCls_2302 = null;
         _craftingInProgress = false;
         if(!param1.getParser().success)
         {
            _SafeStr_4549.clearMixerItems();
            _SafeStr_6711 = false;
            removeInventoryUpdateEvent();
            _SafeStr_4549.setInfoState(1);
         }
         else
         {
            _SafeStr_4549.clearMixerItems();
            _loc2_ = param1.getParser().productData;
            _loc3_ = _container.sessionDataManager.getFloorItemDataByName(_loc2_.furnitureClassName);
            if(!_loc3_)
            {
               return;
            }
            _SafeStr_4549.setInfoState(999,_loc3_);
         }
      }
      
      private function registerForFurniListInvalidate() : void
      {
         _SafeStr_6711 = true;
         if(_SafeStr_6400 == null)
         {
            _SafeStr_6400 = new _SafeCls_2440(onFurniListInvalidate);
            _container.connection.addMessageEvent(_SafeStr_6400);
         }
      }
      
      private function onFurniListInvalidate(param1:_SafeCls_2440) : void
      {
         _container.connection.send(new _SafeCls_3850());
         _container.connection.send(new _SafeCls_3391(_SafeStr_5691));
         removeInventoryUpdateEvent();
      }
      
      public function removeInventoryUpdateEvent() : void
      {
         if(_SafeStr_6400)
         {
            _container.connection.removeMessageEvent(_SafeStr_6400);
            _SafeStr_6400 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get type() : String
      {
         return "RWE_CRAFTING";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
         addMessageEvents();
         if(_container.inventory && _container.inventory.events)
         {
            _container.inventory.events.addEventListener("HFLPE_FURNI_LIST_PARSED",onFurniListParsed);
         }
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function set widget(param1:CraftingWidget) : void
      {
         _SafeStr_4549 = param1;
      }
      
      public function getWidgetMessages() : Array
      {
         return null;
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RETWE_OPEN_WIDGET","RETWE_CLOSE_WIDGET"];
      }
      
      public function processEvent(param1:Event) : void
      {
         if(_container.roomEngine == null || _SafeStr_4549 == null)
         {
            return;
         }
         var _loc3_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc3_.roomId,_loc3_.objectId,_loc3_.category);
         switch(param1.type)
         {
            case "RETWE_OPEN_WIDGET":
               if(_SafeStr_4549.window != null)
               {
                  return;
               }
               if(_loc2_ != null)
               {
                  _SafeStr_5691 = _loc2_.getId();
                  initializeData();
               }
               break;
            case "RETWE_CLOSE_WIDGET":
               _SafeStr_5691 = -1;
               _SafeStr_4549.hide();
         }
      }
      
      public function get isOwner() : Boolean
      {
         var _loc1_:int = _container.roomEngine.activeRoomId;
         var _loc2_:IRoomObject = _container.roomEngine.getRoomObject(_loc1_,_SafeStr_5691,10);
         return _loc2_ != null && _container.isOwnerOfFurniture(_loc2_);
      }
      
      public function get craftingInProgress() : Boolean
      {
         return _craftingInProgress;
      }
      
      public function set craftingInProgress(param1:Boolean) : void
      {
         _craftingInProgress = param1;
      }
      
      public function get inventoryDirty() : Boolean
      {
         return _SafeStr_6711;
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2375 = "_-M2a"
 * @identifier _SafeCls_2381 = "_-1D"
 * @identifier _SafeCls_2440 = "_-D10"
 * @identifier _SafeCls_2453 = "_-AD"
 * @identifier _SafeCls_2758 = "_-m1D"
 * @identifier _SafeCls_2803 = "_-I1W"
 * @identifier _SafeCls_2897 = "_-fK"
 * @identifier _SafeCls_2944 = "_-K1l"
 * @identifier _SafeCls_3391 = "_-X27"
 * @identifier _SafeCls_3392 = "_-wu"
 * @identifier _SafeCls_3515 = "_-L2f"
 * @identifier _SafeCls_3850 = "_-31J"
 * @identifier _SafePkg_2324 = "_-C1e"
 * @identifier _SafePkg_2376 = "_-S1I"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2454 = "_-K2W"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5691 = "_-G2o"
 * @identifier _SafeStr_5844 = "_-T1A"
 * @identifier _SafeStr_6400 = "_-02l"
 * @identifier _SafeStr_6711 = "_-n15"
 * @identifier _SafeStr_7062 = "_-D2W"
 * @identifier _SafeStr_7471 = "_-H2E"
 * @identifier _SafeStr_8229 = "_-l1N"
 */
