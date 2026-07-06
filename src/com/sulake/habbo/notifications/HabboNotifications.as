package com.sulake.habbo.notifications
{
   import _SafePkg_1971.JSONDecoder;
   import _SafePkg_1789._SafeCls_2219;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications.feed.NotificationController;
   import com.sulake.habbo.notifications.singular.SingularNotificationController;
   import com.sulake.habbo.notifications.utils.PetImageUtility;
   import com.sulake.habbo.notifications.utils.ProductImageUtility;
   import com.sulake.habbo.quest.rewardtrack.IRewardTrackController;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRewardTrackController;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   
   public class HabboNotifications extends _SafeCls_50 implements _SafeCls_180
   {
      
      private var _communication:_SafeCls_73;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _inventory:_SafeCls_588;
      
      private var _friendList:_SafeCls_66;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolBar:IHabboToolbar;
      
      private var _SafeStr_6251:ProductImageUtility;
      
      private var _SafeStr_6444:PetImageUtility;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _habboHelp:IHabboHelp;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _rewardTrack:IRewardTrackController;
      
      private var _SafeStr_6523:NotificationController;
      
      private var _SafeStr_6303:SingularNotificationController;
      
      private var _SafeStr_7156:_SafeCls_1951;
      
      private var _SafeStr_6948:Boolean;
      
      public function HabboNotifications(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_6948 = false;
      }
      
      public function get assetLibrary() : _SafeCls_76
      {
         return assets;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get toolBar() : IHabboToolbar
      {
         return _toolBar;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function get freeFlowChat() : _SafeCls_70
      {
         return _freeFlowChat;
      }
      
      public function get rewardTrack() : IRewardTrackController
      {
         return _rewardTrack;
      }
      
      public function get singularController() : SingularNotificationController
      {
         return _SafeStr_6303;
      }
      
      public function get feedController() : NotificationController
      {
         return _SafeStr_6523;
      }
      
      public function get disabled() : Boolean
      {
         return _SafeStr_6948;
      }
      
      public function set disabled(param1:Boolean) : void
      {
         _SafeStr_6948 = param1;
      }
      
      public function get productImageUtility() : ProductImageUtility
      {
         if(_roomEngine == null || _inventory == null)
         {
            return null;
         }
         if(_SafeStr_6251 == null)
         {
            _SafeStr_6251 = new ProductImageUtility(_roomEngine,_inventory);
         }
         return _SafeStr_6251;
      }
      
      public function get petImageUtility() : PetImageUtility
      {
         if(_roomEngine == null)
         {
            return null;
         }
         if(_SafeStr_6444 == null)
         {
            _SafeStr_6444 = new PetImageUtility(_roomEngine);
         }
         return _SafeStr_6444;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_588):void
         {
            _inventory = param1;
         },false),new ComponentDependency(new IIDHabboFriendList(),function(param1:_SafeCls_66):void
         {
            _friendList = param1;
         },false),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },false,[{
            "type":"CATALOG_BUILDER_MEMBERSHIP_EXPIRED",
            "callback":onBuilderMembershipExpired
         },{
            "type":"CATALOG_BUILDER_MEMBERSHIP_IN_GRACE",
            "callback":onBuilderMembershipInGrace
         },{
            "type":"COLLECTIBLES_CLAIM_FAIL",
            "callback":onCollectiblesClaimFail
         },{
            "type":"COLLECTIBLE_CLAIM_SUCCESS",
            "callback":onCollectiblesClaimSuccess
         },{
            "type":"COLLECTIBLE_CLAIM_WAIT",
            "callback":onCollectiblesClaimWait
         },{
            "type":"COLLECTIBLES_MINT_FAIL",
            "callback":onCollectiblesMintFail
         },{
            "type":"COLLECTIBLES_MINT_SUCCESS",
            "callback":onCollectiblesMintSuccess
         }]),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolBar = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _habboHelp = param1;
         }),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDRewardTrackController(),function(param1:IRewardTrackController):void
         {
            _rewardTrack = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderManager = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_6303 = new SingularNotificationController(this);
         _SafeStr_7156 = new _SafeCls_1951(this,_communication);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_7156 != null)
         {
            _SafeStr_7156.dispose();
            _SafeStr_7156 = null;
         }
         if(_SafeStr_6523 != null)
         {
            _SafeStr_6523.dispose();
            _SafeStr_6523 = null;
         }
         if(_SafeStr_6444 != null)
         {
            _SafeStr_6444.dispose();
            _SafeStr_6444 = null;
         }
         if(_SafeStr_6251 != null)
         {
            _SafeStr_6251.dispose();
            _SafeStr_6251 = null;
         }
         super.dispose();
      }
      
      public function activate() : void
      {
         if(_SafeStr_6523 != null)
         {
            _SafeStr_6523.setFeedEnabled(true);
         }
         _communication.connection.send(new _SafeCls_2219());
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function addSongPlayingNotification(param1:String, param2:String) : void
      {
         _SafeStr_6303.addSongPlayingNotification(param1,param2);
      }
      
      public function addItem(param1:String, param2:String, param3:String = null, param4:String = null, param5:Object = null) : void
      {
         var _loc6_:BitmapData = null;
         if(param3 != null)
         {
            _loc6_ = (assets.getAssetByName(param3).content as BitmapData).clone();
         }
         addItemWithBitmap(param1,param2,_loc6_,param4,param5);
      }
      
      public function addItemWithBitmap(param1:String, param2:String, param3:BitmapData = null, param4:String = null, param5:Object = null) : void
      {
         _SafeStr_6303.addItem(param1,param2,param3,null,null,param4,param5);
      }
      
      public function removeNotificationById(param1:String) : void
      {
         if(_SafeStr_6303 == null || param1 == null)
         {
            return;
         }
         _SafeStr_6303.removeNotificationById(param1);
      }
      
      public function showNotification(param1:String, param2:_SafeCls_481 = null) : void
      {
         var _loc7_:Object = null;
         var _loc9_:String = null;
         var _loc5_:String = null;
         var _loc3_:Boolean = false;
         var _loc11_:String = null;
         var _loc6_:BitmapData = null;
         var _loc10_:_SafeCls_1742 = null;
         if(param2 == null)
         {
            param2 = new _SafeCls_481();
         }
         var _loc4_:String = "notification." + param1;
         if(propertyExists(_loc4_))
         {
            _loc7_ = new JSONDecoder(getProperty(_loc4_),true).getValue();
            for(var _loc8_ in _loc7_)
            {
               param2[_loc8_] = _loc7_[_loc8_];
            }
         }
         if(param2["display"] == "BUBBLE")
         {
            _loc9_ = getNotificationPart(param2,param1,"message",true);
            _loc5_ = getNotificationPart(param2,param1,"linkUrl",false);
            _loc3_ = _loc5_ != null && _loc5_.substr(0,6) == "event:";
            _loc11_ = getNotificationImageUrl(param2,param1);
            _loc6_ = null;
            if(_loc11_ != null && _loc11_.indexOf("${image.library.url}") == -1)
            {
               _loc10_ = assets.getAssetByName(_loc11_);
               if(_loc10_ != null)
               {
                  _loc6_ = (assets.getAssetByName(_loc11_).content as BitmapData).clone();
                  if(_loc6_ != null)
                  {
                     _loc11_ = null;
                  }
               }
            }
            _SafeStr_6303.addItem(_loc9_,"info",_loc6_,_loc11_,null,_loc3_ ? _loc5_.substr(6) : _loc5_);
         }
         else
         {
            new NotificationPopup(this,param1,param2);
         }
      }
      
      public function getNotificationPart(param1:_SafeCls_481, param2:String, param3:String, param4:Boolean) : String
      {
         var _loc5_:String = null;
         if(param1.hasKey(param3))
         {
            return param1.getValue(param3);
         }
         _loc5_ = ["notification",param2,param3].join(".");
         if(localization.hasLocalization(_loc5_) || param4)
         {
            return localization.getLocalizationWithParamMap(_loc5_,_loc5_,param1);
         }
         return null;
      }
      
      public function getNotificationImageUrl(param1:_SafeCls_481, param2:String) : String
      {
         var _loc3_:String = param1.getValue("image");
         if(_loc3_ == null)
         {
            _loc3_ = "${image.library.url}notifications/" + param2.replace(/\./g,"_") + ".png";
         }
         return _loc3_;
      }
      
      private function onBuilderMembershipInGrace(param1:CatalogEvent) : void
      {
         showNotification("builders_club.membership_in_grace",null);
      }
      
      private function onBuilderMembershipExpired(param1:CatalogEvent) : void
      {
         showNotification("builders_club.membership_expired",null);
      }
      
      private function onCollectiblesClaimFail(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("collectibles.claiming.failed"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesClaimSuccess(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("collectibles.claiming.success"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesClaimWait(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("collectibles.claiming.wait"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesMintFail(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("shop.minting.failed"),"info","icon_curator_stamp_large_png");
      }
      
      private function onCollectiblesMintSuccess(param1:CatalogEvent) : void
      {
         addItem(localization.getLocalization("shop.minting.success"),"info","icon_curator_stamp_large_png");
      }
      
      public function createLinkEvent(param1:String) : void
      {
         context.createLinkEvent(param1);
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2219 = "_-ot"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1971 = "_-31o"
 * @identifier _SafeStr_6251 = "_-O2z"
 * @identifier _SafeStr_6303 = "_-Z24"
 * @identifier _SafeStr_6444 = "_-K2c"
 * @identifier _SafeStr_6523 = "_-8C"
 * @identifier _SafeStr_6948 = "_-Si"
 * @identifier _SafeStr_7156 = "_-R2X"
 */
