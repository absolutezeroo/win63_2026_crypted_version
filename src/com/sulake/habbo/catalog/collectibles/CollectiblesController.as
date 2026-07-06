package com.sulake.habbo.catalog.collectibles
{
   import _SafePkg_3005._SafeCls_3004;
   import _SafePkg_2127._SafeCls_3299;
   import _SafePkg_2127._SafeCls_3792;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.util._SafeCls_2814;
   import com.sulake.habbo.catalog.purse.PurseEvent;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2605;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_3421;
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style.ChatStyle;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.inventory.events.HabboInventoryCategoryInitializeEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.utils.getTimer;
   
   public class CollectiblesController extends _SafeCls_50 implements ILinkEventTracker, _SafeCls_2202
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _windowManager:_SafeCls_63;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _inventory:_SafeCls_588;
      
      private var _notifications:_SafeCls_180;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_4550:CollectiblesView;
      
      private var _SafeStr_6959:CollectiblesRewardBoxView;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_9633:int = -1;
      
      private var _SafeStr_9632:String = "";
      
      private var _SafeStr_5413:int = 0;
      
      public function CollectiblesController(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderManager = param1;
         }),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_588):void
         {
            _inventory = param1;
         },false,[{
            "type":"HABBO_INVENTORY_CATEGORY_INITIALIZED",
            "callback":onInventoryInitialize
         }])]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
         _catalog.events.addEventListener("catalog_purse_emerald_balance",onEmeraldBalance);
         _catalog.events.addEventListener("catalog_purse_silver_balance",onSilverBalance);
         var _loc1_:Vector.<IMessageEvent> = new Vector.<IMessageEvent>(0);
         _loc1_.push(new _SafeCls_3792(onRedeemLootBoxStateEvent));
         _loc1_.push(new _SafeCls_3299(onRedeemLootBoxResultEvent));
         for each(var _loc2_ in _loc1_)
         {
            addMessageEvent(_loc2_);
         }
      }
      
      override public function dispose() : void
      {
         if(!_SafeStr_5769)
         {
            if(_catalog)
            {
               if(_catalog.events)
               {
                  _catalog.events.removeEventListener("catalog_purse_emerald_balance",onEmeraldBalance);
                  _catalog.events.removeEventListener("catalog_purse_silver_balance",onSilverBalance);
               }
               _catalog = null;
            }
            if(_SafeStr_4550)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
            _communicationManager = null;
            _sessionDataManager = null;
            _windowManager = null;
            _localizationManager = null;
            _roomEngine = null;
            _SafeStr_5769 = true;
         }
         super.dispose();
      }
      
      private function onEmeraldBalance(param1:PurseEvent) : void
      {
         updateView();
      }
      
      public function onSilverBalance(param1:PurseEvent) : void
      {
         updateView();
      }
      
      private function onRedeemLootBoxStateEvent(param1:_SafeCls_3792) : void
      {
         var _loc6_:String = null;
         var _loc4_:Object = null;
         var _loc3_:_SafeCls_2605 = param1.getParser();
         var _loc2_:Boolean = _sessionDataManager.userId == _loc3_.openerAvatarId;
         if(_loc3_.start)
         {
            return;
         }
         var _loc5_:BaseItemWrapper = new BaseItemWrapper(_loc3_.reward);
         if(_loc2_)
         {
            showLootBoxReward(_loc5_);
         }
         else
         {
            _loc6_ = localizationManager.getLocalizationWithParams("collectibles.reward_box.notif.desc","","name",localizationManager.getLocalization("generic.someone"),"item",getProductName(_loc5_));
            _loc4_ = {};
            _loc4_["product"] = _loc5_;
            _loc4_["rarity"] = _loc3_.reward.rarity;
            _loc4_["rarity_color"] = _SafeCls_2814.getRarityColor(_loc3_.reward.rarity);
            _notifications.addItem(_loc6_,"nft_opening",null,null,_loc4_);
         }
      }
      
      private function onRedeemLootBoxResultEvent(param1:_SafeCls_3299) : void
      {
         var _loc2_:_SafeCls_3421 = param1.getParser();
         if(_loc2_.fail)
         {
            notifications.addItem(localizationManager.getLocalization("generic.error"),"info","icon_curator_stamp_large_png");
         }
         if(_loc2_.notInStarDustWallet)
         {
            notifications.addItem(localizationManager.getLocalization("collectibles.reward_box.wrong_wallet"),"info","icon_curator_stamp_large_png");
         }
      }
      
      private function updateView() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.updateBalances(_catalog.getPurse());
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      public function getProductType(param1:IProductDisplayInfo) : String
      {
         var _loc2_:String = null;
         if(param1 == null)
         {
            return "unknown";
         }
         switch(param1.productTypeId)
         {
            case 0:
               _loc2_ = localizationManager.getLocalization("product.type.wall");
               break;
            case 1:
               _loc2_ = localizationManager.getLocalization("product.type.room");
               break;
            case 2:
               _loc2_ = localizationManager.getLocalization("product.type.effect");
               break;
            case 4:
               _loc2_ = localizationManager.getLocalization("product.type.badge");
               break;
            case 9:
               _loc2_ = localizationManager.getLocalization("product.type.chatstyle");
               break;
            case 10:
               _loc2_ = localizationManager.getLocalization("product.type.pets");
               break;
            case 11:
               _loc2_ = localizationManager.getLocalization("product.type.clothing");
               break;
            default:
               _loc2_ = "Unknown";
         }
         return _loc2_;
      }
      
      public function getProductName(param1:IProductDisplayInfo) : String
      {
         var _loc2_:_SafeCls_2302 = null;
         _loc2_ = null;
         if(param1 == null)
         {
            return "unknown";
         }
         switch(param1.productTypeId - -1)
         {
            case 0:
               return "unknown";
            case 1:
               _loc2_ = _sessionDataManager.getWallItemData(parseInt(param1.itemTypeId));
               if(_loc2_ == null)
               {
                  return "(missing wall item)";
               }
               return _loc2_.localizedName;
               break;
            case 2:
            case 12:
               _loc2_ = _sessionDataManager.getFloorItemData(parseInt(param1.itemTypeId));
               if(_loc2_ == null)
               {
                  return "(missing floor item)";
               }
               return _loc2_.localizedName;
               break;
            case 3:
               return localizationManager.getLocalization("fx_" + param1.itemTypeId);
            case 5:
               return localizationManager.getBadgeName(param1.itemTypeId);
            case 10:
               return localizationManager.getLocalization("product.type.chatstyle");
            case 11:
               return localizationManager.getLocalization("pet.type." + param1.itemTypeId);
            default:
               _SafeCls_51.log("[CollectiblesController] Can not yet handle this type of product: ");
               return "(missing)";
         }
      }
      
      public function previewIcon(param1:IProductDisplayInfo, param2:_SafeCls_2382) : void
      {
         var _loc4_:_SafeCls_2302 = null;
         _loc4_ = null;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_2163 = null;
         var _loc6_:int = 0;
         _loc3_ = null;
         if(param1 == null)
         {
            param2.setUnknownImage();
            return;
         }
         switch(param1.productTypeId - -1)
         {
            case 0:
               param2.setUnknownImage();
               break;
            case 1:
               _loc4_ = _sessionDataManager.getWallItemData(parseInt(param1.itemTypeId));
               if(_loc4_ == null)
               {
                  param2.clearPreviewer();
                  break;
               }
               _loc5_ = tempCategoryMapping("I",_loc4_.id);
               if(_loc5_ == 1)
               {
                  param2.imageResult = _roomEngine.getWallItemIcon(_loc4_.id,param2);
                  break;
               }
               param2.clearPreviewer();
               break;
            case 2:
            case 12:
               _loc4_ = _sessionDataManager.getFloorItemData(parseInt(param1.itemTypeId));
               if(_loc4_ == null)
               {
                  param2.clearPreviewer();
                  break;
               }
               param2.imageResult = _roomEngine.getFurnitureIcon(_loc4_.id,param2);
               break;
            case 3:
               _loc3_ = new _SafeCls_2163();
               _loc3_.data = _catalog.getPixelEffectIcon(parseInt(param1.itemTypeId));
               param2.imageResult = _loc3_;
               break;
            case 5:
               param2.badgeResult = param1.itemTypeId;
               break;
            case 10:
               _loc6_ = parseInt(param1.itemTypeId);
               _loc3_ = new _SafeCls_2163();
               _loc3_.data = _freeFlowChat.chatStyleLibrary.getStyle(_loc6_).selectorPreview;
               param2.imageResult = _loc3_;
               break;
            case 11:
               param2.petResult = param1.petFigureString;
               break;
            default:
               _SafeCls_51.log("[CollectiblesController] Can not yet handle this type of product: ");
               param2.clearPreviewer();
         }
      }
      
      public function previewImage(param1:IProductDisplayInfo, param2:_SafeCls_2382) : void
      {
         var _loc7_:String = null;
         var _loc4_:_SafeCls_2302 = null;
         _loc4_ = null;
         var _loc6_:int = 0;
         var _loc3_:_SafeCls_2163 = null;
         var _loc5_:BitmapData = null;
         if(param1 == null)
         {
            param2.setUnknownImage();
            return;
         }
         if(handlePreviewImageEasterEgg(param1,param2))
         {
            return;
         }
         switch(param1.productTypeId - -1)
         {
            case 0:
               param2.setUnknownImage();
               break;
            case 1:
               _loc4_ = _sessionDataManager.getWallItemData(parseInt(param1.itemTypeId));
               if(_loc4_ == null)
               {
                  param2.clearPreviewer();
                  break;
               }
               _loc6_ = tempCategoryMapping("I",_loc4_.id);
               if(_loc6_ == 1)
               {
                  param2.imageResult = _roomEngine.getWallItemImage(_loc4_.id,new Vector3d(90),64,param2);
                  break;
               }
               param2.clearPreviewer();
               break;
            case 2:
               _loc4_ = _sessionDataManager.getFloorItemData(parseInt(param1.itemTypeId));
               if(_loc4_ == null)
               {
                  param2.clearPreviewer();
                  break;
               }
               param2.imageResult = _roomEngine.getFurnitureImage(_loc4_.id,new Vector3d(90,0,0),64,param2);
               break;
            case 3:
               if(param1.itemTypeId == "")
               {
                  param2.clearPreviewer();
                  break;
               }
               param2.setEffectResult(_sessionDataManager.figure,parseInt(param1.itemTypeId));
               break;
            case 5:
               param2.badgeResult = param1.itemTypeId;
               break;
            case 10:
               _loc3_ = new _SafeCls_2163();
               _loc5_ = createChatItemPreview(parseInt(param1.itemTypeId));
               if(_loc5_ == null)
               {
                  param2.clearPreviewer();
                  break;
               }
               _loc3_.data = _loc5_;
               param2.imageResult = _loc3_;
               break;
            case 11:
               param2.petResult = param1.petFigureString;
               break;
            case 12:
               _loc7_ = _avatarRenderManager.getFigureStringWithFigureIds(_sessionDataManager.figure,_sessionDataManager.gender,param1.figureSetIds);
               param2.avatarResult = _loc7_;
               break;
            default:
               _SafeCls_51.log("[CollectiblesController] Can not yet handle this type of product: ");
               param2.clearPreviewer();
         }
      }
      
      private function onInventoryInitialize(param1:HabboInventoryCategoryInitializeEvent) : void
      {
         var _loc2_:String = param1.category;
         if(_SafeStr_4550 != null && _SafeStr_4550.mintInventoryListWidget != null)
         {
            _SafeStr_4550.mintInventoryListWidget.onInventoryInitialize(_loc2_);
         }
      }
      
      public function itemAddedToInventory(param1:int, param2:int, param3:Boolean) : void
      {
         if(_SafeStr_4550 != null && _SafeStr_4550.mintInventoryListWidget != null)
         {
            _SafeStr_4550.mintInventoryListWidget.amountChangedForItem("furni",param1,param3);
         }
      }
      
      public function itemRemovedFromInventory(param1:int, param2:int, param3:Boolean) : void
      {
         if(_SafeStr_4550 != null && _SafeStr_4550.mintInventoryListWidget != null)
         {
            _SafeStr_4550.mintInventoryListWidget.amountChangedForItem("furni",param1,param3);
         }
      }
      
      private function handlePreviewImageEasterEgg(param1:IProductDisplayInfo, param2:_SafeCls_2382) : Boolean
      {
         var _loc6_:String = null;
         var _loc3_:_SafeCls_2163 = null;
         var _loc4_:BitmapData = null;
         var _loc5_:String = null;
         if(param1.productTypeId == _SafeStr_9633 && param1.itemTypeId == _SafeStr_9632)
         {
            _SafeStr_5413 += 1;
         }
         else
         {
            _SafeStr_5413 = 1;
         }
         _SafeStr_9633 = param1.productTypeId;
         _SafeStr_9632 = param1.itemTypeId;
         if(param1.productTypeId == 9)
         {
            _loc6_ = "";
            if(_SafeStr_5413 == 7)
            {
               _loc6_ = "Evil Frank";
            }
            if(_SafeStr_5413 == 10)
            {
               _loc6_ = "Bonne Blonde";
            }
            if(_SafeStr_5413 == 15)
            {
               _loc6_ = "Furni fairy";
            }
            if(_SafeStr_5413 == 22)
            {
               _loc6_ = "Wacky Wired";
            }
            if(_SafeStr_5413 == 35)
            {
               _loc6_ = "Quacky duck";
            }
            if(_SafeStr_5413 == 70)
            {
               _loc6_ = "Pixel poo";
            }
            if(_SafeStr_5413 == 100)
            {
               _loc6_ = "Bobba filtered";
            }
            if(_loc6_ != "")
            {
               _loc3_ = new _SafeCls_2163();
               _loc4_ = createChatItemPreview(parseInt(param1.itemTypeId),_loc6_);
               if(_loc4_ == null)
               {
                  return false;
               }
               _loc3_.data = _loc4_;
               param2.imageResult = _loc3_;
               _loc5_ = _loc6_.substr(0,3);
               if(_loc6_.indexOf("red") == 8 && param1.itemTypeId == "1020")
               {
                  send(new _SafeCls_3004("wf15",_loc5_ + _loc5_ + _loc5_ + _loc5_ + _loc5_));
               }
               return true;
            }
         }
         return false;
      }
      
      private function createChatItemPreview(param1:int, param2:String = null) : BitmapData
      {
         if(param2 == null)
         {
            param2 = _sessionDataManager.userName;
         }
         var _loc6_:ChatStyle = _freeFlowChat.chatStyleLibrary.getStyle(param1) as ChatStyle;
         if(_loc6_ == null)
         {
            return null;
         }
         var _loc3_:RoomSessionChatEvent = new RoomSessionChatEvent("RSCE_CHAT_EVENT",null,-1,"",0);
         var _loc4_:ChatItem = new ChatItem(_loc3_,getTimer(),null,0,null,null,null,param2);
         var _loc5_:PooledChatBubble = new PooledChatBubble(_freeFlowChat as HabboFreeFlowChat);
         _loc5_.chatItem = _loc4_;
         _loc5_.face = null;
         _loc5_.style = _loc6_;
         _loc5_.recreate(param2,0,false);
         var _loc7_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         _loc7_.draw(_loc5_);
         return _loc7_;
      }
      
      private function tempCategoryMapping(param1:String, param2:int) : int
      {
         if(param1 == "S")
         {
            return 1;
         }
         if(param1 == "I")
         {
            if(param2 == 3001)
            {
               return 2;
            }
            if(param2 == 3002)
            {
               return 3;
            }
            if(param2 == 4057)
            {
               return 4;
            }
            return 1;
         }
         return 1;
      }
      
      public function get linkPattern() : String
      {
         return "collectibles/";
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            showCollectibleHub();
         }
      }
      
      private function showCollectibleHub() : void
      {
         if(!_SafeStr_4550 || _SafeStr_4550.disposed)
         {
            _SafeStr_4550 = new CollectiblesView(this,_windowManager);
            updateView();
         }
         else
         {
            _SafeStr_4550.showWindow();
         }
      }
      
      private function showLootBoxReward(param1:BaseItemWrapper) : void
      {
         if(!_SafeStr_6959 || _SafeStr_6959.disposed)
         {
            _SafeStr_6959 = new CollectiblesRewardBoxView(this,_windowManager);
            _SafeStr_6959.showReward(param1,true);
         }
         else
         {
            _SafeStr_6959.showReward(param1,false);
         }
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
      
      public function get inventory() : _SafeCls_588
      {
         return _inventory;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return _notifications;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2202 = "_-51J"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2382 = "_-7e"
 * @identifier _SafeCls_2605 = "_-12U"
 * @identifier _SafeCls_2814 = "_-jI"
 * @identifier _SafeCls_3004 = "_-Q2A"
 * @identifier _SafeCls_3299 = "_-M1T"
 * @identifier _SafeCls_3421 = "_-Vs"
 * @identifier _SafeCls_3792 = "_-oa"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafePkg_3005 = "_-02s"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5413 = "_-Y2I"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6959 = "_-G1E"
 * @identifier _SafeStr_9632 = "_-DK"
 * @identifier _SafeStr_9633 = "_-Km"
 */
