package com.sulake.habbo.ui.widget.furniture.contextmenu
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.groups._SafeCls_92;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.handler.FurnitureContextMenuWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.contextmenu.ContextInfoView;
   import com.sulake.habbo.ui.widget.contextmenu._SafeCls_1870;
   import com.sulake.habbo.ui.widget.furniture.effectbox.EffectBoxOpenDialogView;
   import com.sulake.habbo.ui.widget.furniture.friendfurni.FriendFurniContextMenuView;
   import com.sulake.habbo.ui.widget.furniture.guildfurnicontextmenu.GuildFurnitureContextMenuView;
   import com.sulake.habbo.ui.widget.furniture.mysterybox.MysteryBoxContextMenuView;
   import com.sulake.habbo.ui.widget.furniture.mysterybox.MysteryBoxOpenDialogView;
   import com.sulake.habbo.ui.widget.furniture.mysterytrophy.MysteryTrophyOpenDialogView;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   
   public class FurnitureContextMenuWidget extends RoomWidgetBase implements _SafeCls_1870, _SafeCls_64
   {
      
      private var _SafeStr_4617:_SafeCls_50;
      
      private var _SafeStr_4550:FurnitureContextInfoView;
      
      private var _selectedObject:IRoomObject = null;
      
      private var _SafeStr_5789:GuildFurnitureContextMenuView;
      
      private var _SafeStr_6679:RandomTeleportContextMenuView;
      
      private var _SafeStr_6908:MonsterPlantSeedContextMenuView;
      
      private var _SafeStr_5512:MonsterPlantSeedConfirmationView;
      
      private var _SafeStr_6094:EffectBoxOpenDialogView;
      
      private var _SafeStr_5601:MysteryBoxContextMenuView;
      
      private var _SafeStr_5901:MysteryTrophyOpenDialogView;
      
      private var _SafeStr_6960:MysteryBoxOpenDialogView;
      
      private var _SafeStr_5807:FriendFurniContextMenuView;
      
      private var _SafeStr_5639:GenericUsableFurnitureContextMenuView;
      
      private var _catalog:IHabboCatalog;
      
      private var _container:IRoomWidgetHandlerContainer = null;
      
      private var _SafeStr_6070:PurchasableClothingConfirmationView;
      
      public function FurnitureContextMenuWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_49, param5:_SafeCls_85, param6:_SafeCls_50, param7:_SafeCls_92, param8:IHabboCatalog)
      {
         super(param1,param2,param3,param5);
         _SafeStr_4617 = param6;
         _SafeStr_5789 = new GuildFurnitureContextMenuView(this,param7,param2);
         _SafeStr_6679 = new RandomTeleportContextMenuView(this);
         _SafeStr_6908 = new MonsterPlantSeedContextMenuView(this);
         _SafeStr_5601 = new MysteryBoxContextMenuView(this);
         _SafeStr_5807 = new FriendFurniContextMenuView(this);
         _SafeStr_5639 = new GenericUsableFurnitureContextMenuView(this);
         _SafeStr_5512 = new MonsterPlantSeedConfirmationView(this);
         _SafeStr_6960 = new MysteryBoxOpenDialogView(this);
         _SafeStr_6094 = new EffectBoxOpenDialogView(this);
         _SafeStr_5901 = new MysteryTrophyOpenDialogView(this);
         _SafeStr_6070 = new PurchasableClothingConfirmationView(this);
         _catalog = param8;
         this.handler.widget = this;
         this.handler.roomEngine.events.addEventListener("REOE_REMOVED",onRoomObjectRemoved);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4617.removeUpdateReceiver(this);
         removeView(_SafeStr_4550,false);
         _SafeStr_5789.dispose();
         _SafeStr_5789 = null;
         _SafeStr_6679.dispose();
         _SafeStr_6679 = null;
         _SafeStr_6908.dispose();
         _SafeStr_6908 = null;
         _SafeStr_5512.dispose();
         _SafeStr_5512 = null;
         _SafeStr_5601.dispose();
         _SafeStr_5601 = null;
         _SafeStr_6960.dispose();
         _SafeStr_6960 = null;
         _SafeStr_5807.dispose();
         _SafeStr_5807 = null;
         _SafeStr_5639.dispose();
         _SafeStr_5639 = null;
         _SafeStr_6094.dispose();
         _SafeStr_6094 = null;
         _SafeStr_5901.dispose();
         _SafeStr_5901 = null;
         _SafeStr_6070.dispose();
         _SafeStr_6070 = null;
         _catalog = null;
         super.dispose();
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return _container;
      }
      
      public function get handler() : FurnitureContextMenuWidgetHandler
      {
         return _SafeStr_4574 as FurnitureContextMenuWidgetHandler;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _container ? _container.roomEngine : null;
      }
      
      public function hideContextMenu(param1:IRoomObject) : void
      {
         if(_selectedObject != null && _selectedObject.getId() == param1.getId())
         {
            removeView(_SafeStr_4550,false);
            _SafeStr_4617.removeUpdateReceiver(this);
            _selectedObject = null;
         }
      }
      
      public function showGuildFurnitureContextMenu(param1:IRoomObject, param2:int, param3:String, param4:int, param5:Boolean, param6:Boolean) : void
      {
         _selectedObject = param1;
         _SafeStr_5789._SafeStr_8144 = param2;
         _SafeStr_5789._SafeStr_7965 = param4;
         _SafeStr_5789._SafeStr_8163 = param5;
         _SafeStr_5789._SafeStr_7709 = param6;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         _SafeStr_4550 = _SafeStr_5789;
         FurnitureContextInfoView.setup(_SafeStr_4550,param1,param3);
         _SafeStr_4617.registerUpdateReceiver(this,10);
      }
      
      public function showRandomTeleportContextMenu(param1:IRoomObject, param2:int) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         _SafeStr_6679.objectCategory = param2;
         _SafeStr_4550 = _SafeStr_6679;
         FurnitureContextInfoView.setup(_SafeStr_4550,param1);
         _SafeStr_4617.registerUpdateReceiver(this,10);
      }
      
      public function showMonsterPlantSeedContextMenu(param1:IRoomObject, param2:int) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         _SafeStr_6908.objectCategory = param2;
         _SafeStr_4550 = _SafeStr_6908;
         FurnitureContextInfoView.setup(_SafeStr_4550,param1);
         _SafeStr_4617.registerUpdateReceiver(this,10);
      }
      
      public function showPlantSeedConfirmationDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(!_SafeStr_5512)
         {
            _SafeStr_5512 = new MonsterPlantSeedConfirmationView(this);
         }
         _SafeStr_5512.open(param1.getId());
      }
      
      public function showPurchasableClothingConfirmationDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(!_SafeStr_6070)
         {
            _SafeStr_6070 = new PurchasableClothingConfirmationView(this);
         }
         _SafeStr_6070.open(param1.getId());
      }
      
      public function showEffectBoxOpenDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(!_SafeStr_6094)
         {
            _SafeStr_6094 = new EffectBoxOpenDialogView(this);
         }
         _SafeStr_6094.open(param1.getId());
      }
      
      public function showMysteryTrophyOpenDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(!_SafeStr_5901)
         {
            _SafeStr_5901 = new MysteryTrophyOpenDialogView(this);
         }
         _SafeStr_5901.open(param1.getId());
      }
      
      private function removePlantSeedConfirmationView() : void
      {
         if(_SafeStr_5512 != null)
         {
            _SafeStr_5512.close();
         }
      }
      
      public function showMysteryBoxContextMenu(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(_SafeStr_5601 == null)
         {
            _SafeStr_5601 = new MysteryBoxContextMenuView(this);
         }
         _SafeStr_5601.isOwnerMode = handler.container.isOwnerOfFurniture(param1);
         _SafeStr_5601.show();
         _SafeStr_4550 = _SafeStr_5601;
         FurnitureContextInfoView.setup(_SafeStr_4550,param1);
         _SafeStr_4617.registerUpdateReceiver(this,10);
      }
      
      public function showFriendFurnitureContextMenu(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(_SafeStr_5807 == null)
         {
            _SafeStr_5807 = new FriendFurniContextMenuView(this);
         }
         _SafeStr_5807.show();
         _SafeStr_4550 = _SafeStr_5807;
         FurnitureContextInfoView.setup(_SafeStr_4550,param1);
         _SafeStr_4617.registerUpdateReceiver(this,10);
      }
      
      public function showUsableFurnitureContextMenu(param1:IRoomObject, param2:int) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         if(_SafeStr_5639 == null)
         {
            _SafeStr_5639 = new GenericUsableFurnitureContextMenuView(this);
         }
         _SafeStr_5639.show();
         _SafeStr_5639.objectCategory = param2;
         _SafeStr_4550 = _SafeStr_5639;
         FurnitureContextInfoView.setup(_SafeStr_4550,param1);
         _SafeStr_4617.registerUpdateReceiver(this,10);
      }
      
      public function showMysteryBoxOpenDialog(param1:IRoomObject) : void
      {
         _selectedObject = param1;
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         _SafeStr_6960.startOpenFlow(param1);
      }
      
      public function removeView(param1:ContextInfoView, param2:Boolean) : void
      {
         if(param1)
         {
            param1.hide(false);
            if(param1 == _SafeStr_4550)
            {
               _SafeStr_4550 = null;
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_4550 && _selectedObject)
         {
            _SafeStr_4550.update(this.handler.getObjectRectangle(_selectedObject.getId()),this.handler.getObjectScreenLocation(_selectedObject.getId()),param1);
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      private function onRoomObjectRemoved(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.category == 10)
         {
            _loc2_ = param1.objectId;
            if(_selectedObject != null && _selectedObject.getId() == _loc2_)
            {
               removeView(_SafeStr_4550,false);
               removePlantSeedConfirmationView();
               _SafeStr_4617.removeUpdateReceiver(this);
               _selectedObject = null;
            }
         }
      }
      
      public function get friendList() : _SafeCls_66
      {
         return null;
      }
      
      override public function release() : void
      {
         if(_selectedObject != null)
         {
            hideContextMenu(_selectedObject);
         }
         if(_SafeStr_4550 != null)
         {
            removeView(_SafeStr_4550,false);
         }
         super.release();
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_92 = "_-m0"
 * @identifier _SafeCls_1870 = "_-GU"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_5512 = "_-B2Y"
 * @identifier _SafeStr_5601 = "_-gm"
 * @identifier _SafeStr_5639 = "_-727"
 * @identifier _SafeStr_5789 = "_-u1X"
 * @identifier _SafeStr_5807 = "_-ev"
 * @identifier _SafeStr_5901 = "_-329"
 * @identifier _SafeStr_6070 = "_-UQ"
 * @identifier _SafeStr_6094 = "_-sV"
 * @identifier _SafeStr_6679 = "_-E1v"
 * @identifier _SafeStr_6908 = "_-01X"
 * @identifier _SafeStr_6960 = "_-E2a"
 * @identifier _SafeStr_7709 = "_-ZA"
 * @identifier _SafeStr_7965 = "_-B2B"
 * @identifier _SafeStr_8144 = "_-HP"
 * @identifier _SafeStr_8163 = "_-o1v"
 */
