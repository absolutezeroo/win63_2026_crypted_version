package com.sulake.habbo.ui.handler
{
   import _SafePkg_2437._SafeCls_2773;
   import _SafePkg_2424._SafeCls_3394;
   import _SafePkg_3022._SafeCls_3021;
   import _SafePkg_1789._SafeCls_3683;
   import _SafePkg_3296._SafeCls_3295;
   import _SafePkg_2942._SafeCls_4359;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.events.RoomEngineToWidgetEvent;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.ui.widget.furniture.mysterybox.MysteryBoxToolbarExtension;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUseProductMessage;
   import com.sulake.room.object.IRoomObject;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class FurnitureContextMenuWidgetHandler implements IRoomWidgetHandler
   {
      
      private static const PENDING_PURCHASABLE_CLOTHING_TIMEOUT_MS:int = 5000;
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_4549:FurnitureContextMenuWidget;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_6438:IMessageEvent = null;
      
      private var _SafeStr_6714:MysteryBoxToolbarExtension;
      
      private var _SafeStr_6275:IMessageEvent = null;
      
      private var _pendingPurchasableClothingFurniName:String;
      
      private var _SafeStr_7014:String;
      
      private var _SafeStr_7270:String;
      
      private var _SafeStr_7268:int = -1;
      
      public function FurnitureContextMenuWidgetHandler()
      {
         super();
         _SafeStr_6714 = new MysteryBoxToolbarExtension(this);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_6714 != null)
            {
               _SafeStr_6714.dispose();
               _SafeStr_6714 = null;
            }
            unsetContainer();
            if(_SafeStr_4568 != null && _SafeStr_6438)
            {
               _SafeStr_4568.removeMessageEvent(_SafeStr_6438);
               _SafeStr_6438 = null;
            }
            if(_SafeStr_4568 != null && _SafeStr_6275)
            {
               _SafeStr_4568.removeMessageEvent(_SafeStr_6275);
               _SafeStr_6275 = null;
            }
            _SafeStr_4568 = null;
            _SafeStr_4549 = null;
            clearPendingPurchasableClothingRequest();
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get type() : String
      {
         return null;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _container ? _container.roomEngine : null;
      }
      
      private function unsetContainer() : void
      {
         if(_container != null)
         {
            _container.roomEngine.events.removeEventListener("ROWRE_REQUEST_MONSTERPLANT_SEED_PLANT_CONFIRMATION_DIALOG",onMonsterPlantSeedPlantConfirmationDialogRequested);
            _container.roomEngine.events.removeEventListener("ROWRE_REQUEST_PURCHASABLE_CLOTHING_CONFIRMATION_DIALOG",onPurchasableClothingConfirmationDialogRequested);
            _container.roomEngine.events.removeEventListener("RETWE_REQUEST_MYSTERYBOX_OPEN_DIALOG",onMysteryBoxOpenDialogRequested);
            _container.roomEngine.events.removeEventListener("RETWE_REQUEST_EFFECTBOX_OPEN_DIALOG",onEffectBoxOpenDialogRequested);
            _container.roomEngine.events.removeEventListener("RETWE_REQUEST_MYSTERYTROPHY_OPEN_DIALOG",onMysteryTrophyOpenDialogRequested);
         }
         _container = null;
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         unsetContainer();
         _container = param1;
         if(param1 == null)
         {
            return;
         }
         if(_container.roomEngine != null)
         {
            _container.roomEngine.events.addEventListener("ROWRE_REQUEST_MONSTERPLANT_SEED_PLANT_CONFIRMATION_DIALOG",onMonsterPlantSeedPlantConfirmationDialogRequested);
            _container.roomEngine.events.addEventListener("ROWRE_REQUEST_PURCHASABLE_CLOTHING_CONFIRMATION_DIALOG",onPurchasableClothingConfirmationDialogRequested);
            _container.roomEngine.events.addEventListener("RETWE_REQUEST_MYSTERYBOX_OPEN_DIALOG",onMysteryBoxOpenDialogRequested);
            _container.roomEngine.events.addEventListener("RETWE_REQUEST_EFFECTBOX_OPEN_DIALOG",onEffectBoxOpenDialogRequested);
            _container.roomEngine.events.addEventListener("RETWE_REQUEST_MYSTERYTROPHY_OPEN_DIALOG",onMysteryTrophyOpenDialogRequested);
         }
      }
      
      public function set widget(param1:FurnitureContextMenuWidget) : void
      {
         _SafeStr_4549 = param1;
         if(_container.config.getBoolean("mysterybox.tracker.active"))
         {
            _SafeStr_6714.createWindow();
         }
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_4568 = param1;
         if(_SafeStr_4568 == null)
         {
            return;
         }
         if(!_SafeStr_6438)
         {
            _SafeStr_6438 = new _SafeCls_2773(onGuildFurniContextMenuInfo);
            _SafeStr_4568.addMessageEvent(_SafeStr_6438);
         }
         if(!_SafeStr_6275)
         {
            _SafeStr_6275 = new _SafeCls_3295(onFigureSetIds);
            _SafeStr_4568.addMessageEvent(_SafeStr_6275);
         }
      }
      
      public function get roomSession() : IRoomSession
      {
         return _container ? _container.roomSession : null;
      }
      
      public function getFurniData(param1:IRoomObject) : _SafeCls_2302
      {
         var _loc2_:_SafeCls_2302 = null;
         var _loc3_:int = 0;
         if(param1)
         {
            _loc3_ = param1.getModel().getNumber("furniture_type_id");
            _loc2_ = _container.sessionDataManager.getFloorItemData(_loc3_);
         }
         return _loc2_;
      }
      
      public function redeemPurchasableClothing(param1:int, param2:String, param3:String, param4:String) : void
      {
         if(_SafeStr_4568 == null)
         {
            return;
         }
         _pendingPurchasableClothingFurniName = param2;
         _SafeStr_7014 = param3;
         _SafeStr_7270 = param4;
         _SafeStr_7268 = getTimer();
         _SafeStr_4568.send(new _SafeCls_3394(param1));
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWUPM_MONSTERPLANT_SEED"];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         var _loc2_:RoomWidgetUseProductMessage = null;
         if(!param1)
         {
            return null;
         }
         var _loc3_:String = param1.type;
         if("RWUPM_MONSTERPLANT_SEED" === _loc3_)
         {
            _loc2_ = param1 as RoomWidgetUseProductMessage;
            if(_loc2_)
            {
               _container.roomSession.plantSeed(_loc2_.roomObjectId);
            }
         }
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return ["RETWE_OPEN_FURNI_CONTEXT_MENU","RETWE_CLOSE_FURNI_CONTEXT_MENU"];
      }
      
      public function processEvent(param1:Event) : void
      {
         if(_SafeStr_4549 == null)
         {
            return;
         }
         var _loc3_:RoomEngineToWidgetEvent = param1 as RoomEngineToWidgetEvent;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:IRoomObject = getRoomObject(_loc3_.objectId);
         if(_loc2_ == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "RETWE_OPEN_FURNI_CONTEXT_MENU":
               switch(_loc3_.contextMenu)
               {
                  case "FRIEND_FURNITURE":
                     _SafeStr_4549.showFriendFurnitureContextMenu(_loc2_);
                     break;
                  case "MONSTERPLANT_SEED":
                     if(_container.isOwnerOfFurniture(_loc2_))
                     {
                        _SafeStr_4549.showMonsterPlantSeedContextMenu(_loc2_,_loc3_.category);
                     }
                     break;
                  case "MYSTERY_BOX":
                     _SafeStr_4549.showMysteryBoxContextMenu(_loc2_);
                     break;
                  case "RANDOM_TELEPORT":
                     _SafeStr_4549.showRandomTeleportContextMenu(_loc2_,_loc3_.category);
                     break;
                  case "PURCHASABLE_CLOTHING":
                     _SafeStr_4549.showUsableFurnitureContextMenu(_loc2_,_loc3_.category);
               }
               break;
            case "RETWE_CLOSE_FURNI_CONTEXT_MENU":
               _SafeStr_4549.hideContextMenu(_loc2_);
         }
      }
      
      public function update() : void
      {
      }
      
      public function getObjectRectangle(param1:int) : Rectangle
      {
         return _container.roomEngine.getRoomObjectBoundingRectangle(_container.roomSession.roomId,param1,10,_container.getFirstCanvasId());
      }
      
      public function getObjectScreenLocation(param1:int) : Point
      {
         return _container.roomEngine.getRoomObjectScreenLocation(_container.roomSession.roomId,param1,10,_container.getFirstCanvasId());
      }
      
      public function sendGoToHomeRoomMessage(param1:int) : void
      {
         _container.navigator.goToPrivateRoom(param1);
      }
      
      public function sendJoinToGroupMessage(param1:int) : void
      {
         _SafeStr_4568.send(new _SafeCls_3683(param1));
      }
      
      private function getRoomObject(param1:int) : IRoomObject
      {
         if(_container == null)
         {
            return null;
         }
         return _container.roomEngine.getRoomObject(_container.roomSession.roomId,param1,10);
      }
      
      private function onGuildFurniContextMenuInfo(param1:_SafeCls_2773) : void
      {
         var _loc2_:_SafeCls_4359 = null;
         var _loc3_:IRoomObject = null;
         if(_SafeStr_4549 != null)
         {
            _loc2_ = param1.getParser();
            _loc3_ = getRoomObject(_loc2_.objectId);
            if(_loc3_ != null)
            {
               _SafeStr_4549.showGuildFurnitureContextMenu(_loc3_,_loc2_.guildId,_loc2_.guildName,_loc2_.guildHomeRoomId,_loc2_.userIsMember,_loc2_.guildHasReadableForum);
            }
         }
      }
      
      private function onFigureSetIds(param1:_SafeCls_3295) : void
      {
         var _loc2_:Boolean = hasFreshPendingPurchasableClothingRequest();
         if(_SafeStr_4568 == null || !_loc2_)
         {
            if(!_loc2_)
            {
               clearPendingPurchasableClothingRequest();
            }
            return;
         }
         var _loc3_:Vector.<String> = param1.getParser().boundFurnitureNames;
         if(_loc3_ == null || _loc3_.indexOf(_pendingPurchasableClothingFurniName) == -1)
         {
            return;
         }
         _SafeStr_4568.send(new _SafeCls_3021(_SafeStr_7014,_SafeStr_7270));
         clearPendingPurchasableClothingRequest();
      }
      
      private function hasFreshPendingPurchasableClothingRequest() : Boolean
      {
         if(_SafeStr_7268 < 0 || _SafeStr_7014 == null || _SafeStr_7270 == null || _pendingPurchasableClothingFurniName == null)
         {
            return false;
         }
         return getTimer() - _SafeStr_7268 <= 5000;
      }
      
      private function clearPendingPurchasableClothingRequest() : void
      {
         _pendingPurchasableClothingFurniName = null;
         _SafeStr_7014 = null;
         _SafeStr_7270 = null;
         _SafeStr_7268 = -1;
      }
      
      private function onMonsterPlantSeedPlantConfirmationDialogRequested(param1:RoomEngineObjectEvent) : void
      {
         var _loc3_:IRoomObject = null;
         var _loc2_:Boolean = false;
         if(_SafeStr_4549 != null)
         {
            _loc3_ = getRoomObject(param1.objectId);
            if(_loc3_ != null)
            {
               _loc2_ = _container.isOwnerOfFurniture(_loc3_);
               if(!_loc2_)
               {
                  return;
               }
               _SafeStr_4549.showPlantSeedConfirmationDialog(_loc3_);
            }
         }
      }
      
      private function onPurchasableClothingConfirmationDialogRequested(param1:RoomEngineObjectEvent) : void
      {
         var _loc3_:IRoomObject = null;
         var _loc2_:Boolean = false;
         if(_SafeStr_4549 != null)
         {
            _loc3_ = getRoomObject(param1.objectId);
            if(_loc3_ != null)
            {
               _loc2_ = _container.isOwnerOfFurniture(_loc3_);
               if(!_loc2_)
               {
                  return;
               }
               _SafeStr_4549.showPurchasableClothingConfirmationDialog(_loc3_);
            }
         }
      }
      
      private function onEffectBoxOpenDialogRequested(param1:RoomEngineObjectEvent) : void
      {
         var _loc3_:IRoomObject = null;
         var _loc2_:Boolean = false;
         if(_SafeStr_4549 != null)
         {
            _loc3_ = getRoomObject(param1.objectId);
            if(_loc3_ != null)
            {
               _loc2_ = _container.isOwnerOfFurniture(_loc3_);
               if(!_loc2_)
               {
                  return;
               }
               _SafeStr_4549.showEffectBoxOpenDialog(_loc3_);
            }
         }
      }
      
      private function onMysteryTrophyOpenDialogRequested(param1:RoomEngineObjectEvent) : void
      {
         var _loc3_:IRoomObject = null;
         var _loc2_:Boolean = false;
         if(_SafeStr_4549 != null)
         {
            _loc3_ = getRoomObject(param1.objectId);
            if(_loc3_ != null)
            {
               _loc2_ = _container.isOwnerOfFurniture(_loc3_);
               if(!_loc2_)
               {
                  return;
               }
               _SafeStr_4549.showMysteryTrophyOpenDialog(_loc3_);
            }
         }
      }
      
      private function onMysteryBoxOpenDialogRequested(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:IRoomObject = null;
         if(_SafeStr_4549 != null)
         {
            _loc2_ = getRoomObject(param1.objectId);
            if(_loc2_ != null)
            {
               _SafeStr_4549.showMysteryBoxOpenDialog(_loc2_);
            }
         }
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function get widget() : FurnitureContextMenuWidget
      {
         return _SafeStr_4549;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2773 = "_-Dd"
 * @identifier _SafeCls_3021 = "_-Z28"
 * @identifier _SafeCls_3295 = "_-q1O"
 * @identifier _SafeCls_3394 = "_-Jt"
 * @identifier _SafeCls_3683 = "_-R2q"
 * @identifier _SafeCls_4359 = "_-51H"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafePkg_3022 = "_-O2w"
 * @identifier _SafePkg_3296 = "_-Y1S"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_6275 = "_-D1p"
 * @identifier _SafeStr_6438 = "_-Mi"
 * @identifier _SafeStr_6714 = "_-61r"
 * @identifier _SafeStr_7014 = "_-MW"
 * @identifier _SafeStr_7268 = "_-31h"
 * @identifier _SafeStr_7270 = "_-61x"
 */
