package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.MapStuffData;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniActionMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetBadgeDetailsMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenProfileMessage;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils._SafeCls_1824;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.room.object.IRoomObject;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class InfoStandFurniView
   {
      
      private static const _SafeStr_11307:int = -12345678;
      
      private static const _SafeStr_11395:int = -12345679;
      
      protected var _window:IItemListWindow;
      
      protected var _SafeStr_4991:_SafeCls_1828;
      
      protected var _SafeStr_10135:_SafeCls_1728;
      
      protected var _SafeStr_4558:_SafeCls_2254;
      
      protected var _SafeStr_4566:IItemListWindow;
      
      protected var _catalog:IHabboCatalog;
      
      protected var _habboTracking:_SafeCls_72;
      
      protected var _SafeStr_4918:_SafeCls_1728;
      
      protected var _SafeStr_7238:_SafeCls_1728;
      
      protected var _SafeStr_4904:_SafeCls_1728;
      
      protected var _SafeStr_4906:_SafeCls_1728;
      
      protected var _SafeStr_4885:_SafeCls_1728;
      
      private var _pickupMode:int;
      
      private var _SafeStr_5889:int = 0;
      
      protected var _SafeStr_4549:InfoStandWidget;
      
      protected var _SafeStr_4641:IItemListWindow;
      
      private const _SafeStr_10372:int = 0;
      
      private const _SafeStr_11158:int = 1;
      
      private const _SafeStr_11360:int = 2;
      
      public function InfoStandFurniView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         _pickupMode = _SafeStr_10372;
         super();
         _SafeStr_4549 = param1;
         _catalog = param3;
         _habboTracking = HabboTracking.getInstance();
         createWindow(param2);
      }
      
      public function dispose() : void
      {
         _catalog = null;
         _SafeStr_4549 = null;
         _window.dispose();
         _window = null;
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      protected function createWindow(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc5_:int = 0;
         var _loc4_:XmlAsset = _SafeStr_4549.assets.getAssetByName("furni_view") as XmlAsset;
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc4_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4558 = _window.getListItemByName("info_border") as _SafeCls_2254;
         _SafeStr_4566 = _window.getListItemByName("button_list") as IItemListWindow;
         _SafeStr_4991 = _window.getListItemByName("custom_variables") as _SafeCls_1828;
         if(!_SafeStr_4549.handler.container.sessionDataManager.hasSecurity(5))
         {
            _SafeStr_4991.dispose();
            _SafeStr_4991 = null;
         }
         if(_SafeStr_4991 != null)
         {
            _SafeStr_4991.procedure = customVarsWindowProcedure;
            _SafeStr_10135 = IItemListWindow(_SafeStr_4991.findChildByName("variable_list")).removeListItemAt(0);
         }
         if(_SafeStr_4558 != null)
         {
            _SafeStr_4641 = _SafeStr_4558.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_4549.mainContainer.addChild(_window);
         var _loc3_:_SafeCls_1728 = _SafeStr_4558.findChildByTag("close");
         if(_loc3_ != null)
         {
            _loc3_.addEventListener("WME_CLICK",onClose);
         }
         if(_SafeStr_4566 != null)
         {
            _loc5_ = 0;
            while(_loc5_ < _SafeStr_4566.numListItems)
            {
               _loc2_ = _SafeStr_4566.getListItemAt(_loc5_);
               _loc2_.addEventListener("WME_CLICK",onButtonClicked);
               _loc5_++;
            }
         }
         _SafeStr_4918 = _SafeStr_4558.findChildByTag("catalog");
         if(_SafeStr_4918 != null)
         {
            _SafeStr_4918.addEventListener("WME_CLICK",onCatalogButtonClicked);
         }
         _SafeStr_7238 = _SafeStr_4558.findChildByName("bc_place_button");
         if(_SafeStr_7238 != null)
         {
            _SafeStr_7238.addEventListener("WME_CLICK",onBcPlaceMoreButtonClicked);
         }
         _SafeStr_4904 = _SafeStr_4558.findChildByName("rent_button");
         if(_SafeStr_4904 != null)
         {
            _SafeStr_4904.addEventListener("WME_CLICK",onRentButtonClicked);
         }
         _SafeStr_4906 = _SafeStr_4558.findChildByName("extend_button");
         if(_SafeStr_4906 != null)
         {
            _SafeStr_4906.addEventListener("WME_CLICK",onExtendButtonClicked);
         }
         _SafeStr_4885 = _SafeStr_4558.findChildByName("buyout_button");
         if(_SafeStr_4885 != null)
         {
            _SafeStr_4885.addEventListener("WME_CLICK",onBuyoutButtonClicked);
         }
         var _loc6_:IRegionWindow = _SafeStr_4641.getListItemByName("owner_region") as IRegionWindow;
         if(_loc6_ != null)
         {
            _loc6_.addEventListener("WME_CLICK",onOwnerRegion);
            _loc6_.addEventListener("WME_OVER",onOwnerRegion);
            _loc6_.addEventListener("WME_OUT",onOwnerRegion);
         }
         var _loc7_:_SafeCls_1728 = _SafeStr_4558.findChildByName("group_details_container");
         if(_loc7_)
         {
            _loc7_.addEventListener("WME_CLICK",onGroupInfoClicked);
         }
      }
      
      private function customVarsWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc5_:_SafeCls_481 = null;
         var _loc3_:IItemListWindow = null;
         var _loc4_:int = 0;
         var _loc6_:_SafeCls_1828 = null;
         if(param1.type != "WME_CLICK" || _SafeStr_4991 == null)
         {
            return;
         }
         var _loc7_:String = param2.name;
         if("set_values" === _loc7_)
         {
            _loc5_ = new _SafeCls_481();
            _loc3_ = _SafeStr_4991.findChildByName("variable_list") as IItemListWindow;
            _loc4_ = 0;
            while(_loc4_ < _loc3_.numListItems)
            {
               _loc6_ = _loc3_.getListItemAt(_loc4_) as _SafeCls_1828;
               _loc5_[_loc6_.name] = _loc6_.findChildByName("value").caption;
               _loc4_++;
            }
            _SafeStr_4549.handler.setObjectData(_loc5_);
         }
      }
      
      protected function onBuyoutButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_2302 = null;
         if(_catalog != null && _SafeStr_4549 && _SafeStr_4549.furniData)
         {
            _loc2_ = getFurnitureData(_SafeStr_4549.furniData);
            if(_loc2_)
            {
               _catalog.openRentConfirmationWindow(_loc2_,true,_SafeStr_4549.furniData.id);
            }
         }
      }
      
      protected function onExtendButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_2302 = null;
         if(_catalog != null && _SafeStr_4549 && _SafeStr_4549.furniData)
         {
            _loc2_ = getFurnitureData(_SafeStr_4549.furniData);
            if(_loc2_)
            {
               _catalog.openRentConfirmationWindow(_loc2_,false,_SafeStr_4549.furniData.id);
            }
         }
      }
      
      private function getRoomObject(param1:int) : IRoomObject
      {
         var _loc3_:int = _SafeStr_4549.handler.container.roomSession.roomId;
         var _loc2_:IRoomObject = _SafeStr_4549.handler.container.roomEngine.getRoomObject(_loc3_,param1,10);
         if(_loc2_ == null)
         {
            _loc2_ = _SafeStr_4549.handler.container.roomEngine.getRoomObject(_loc3_,param1,20);
         }
         return _loc2_;
      }
      
      private function getFurnitureData(param1:InfoStandFurniData) : _SafeCls_2302
      {
         var _loc4_:_SafeCls_2302 = null;
         var _loc2_:IRoomObject = getRoomObject(param1.id);
         if(_loc2_ == null)
         {
            return null;
         }
         var _loc3_:Boolean = _SafeStr_4549.furniData.category == 20;
         var _loc5_:int = _loc2_.getModel().getNumber("furniture_type_id");
         if(_loc3_)
         {
            _loc4_ = _SafeStr_4549.handler.container.sessionDataManager.getWallItemData(_loc5_);
         }
         else
         {
            _loc4_ = _SafeStr_4549.handler.container.sessionDataManager.getFloorItemData(_loc5_);
         }
         return _loc4_;
      }
      
      protected function onRentButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_catalog != null)
         {
            _catalog.openCatalogPageByOfferId(_SafeStr_4549.furniData.rentOfferId,"NORMAL");
         }
      }
      
      protected function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.close();
      }
      
      public function set name(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("name_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         _loc2_.visible = true;
         _loc2_.height = _loc2_.textHeight + 5;
         updateWindow();
      }
      
      public function set isNft(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_2133 = null;
         var _loc4_:BitmapDataAsset = null;
         var _loc3_:BitmapData = null;
         var _loc5_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("nft_indicator") as _SafeCls_1828;
         if(_loc5_ == null)
         {
            return;
         }
         _loc5_.height = param1 ? 22 : 0;
         _loc5_.visible = param1;
         if(param1)
         {
            _loc2_ = _SafeStr_4558.findChildByName("nft_icon") as _SafeCls_2133;
            if(_loc2_ != null)
            {
               _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
               _loc4_ = _SafeStr_4549.assets.getAssetByName("icon_nft") as BitmapDataAsset;
               _loc3_ = _loc4_.content as BitmapData;
               _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
               _loc2_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            }
         }
         updateWindow();
      }
      
      public function set furniImage(param1:BitmapData) : void
      {
         setImage(param1,"image");
      }
      
      private function setImage(param1:BitmapData, param2:String) : void
      {
         var _loc3_:_SafeCls_2133 = _SafeStr_4558.findChildByName(param2) as _SafeCls_2133;
         if(_loc3_ == null)
         {
            return;
         }
         if(param1 == null)
         {
            param1 = new BitmapData(_loc3_.width,40,true);
         }
         _loc3_.height = Math.min(param1.height,200);
         _loc3_.bitmap = param1.clone();
         _loc3_.visible = true;
         updateWindow();
      }
      
      public function set description(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("description_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         _loc2_.height = _loc2_.textHeight + 5;
         updateWindow();
      }
      
      public function setOwnerInfo(param1:int, param2:String) : void
      {
         var _loc5_:IRegionWindow = null;
         var _loc6_:ITextWindow = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc7_:_SafeCls_1728 = null;
         var _loc4_:_SafeCls_1728 = null;
         _SafeStr_5889 = param1;
         if(_SafeStr_5889 == 0)
         {
            showWindow("owner_region",false);
            showWindow("owner_spacer",false);
         }
         else
         {
            _loc5_ = _SafeStr_4641.getListItemByName("owner_region") as IRegionWindow;
            _loc6_ = _loc5_.findChildByName("owner_name") as ITextWindow;
            _loc3_ = _loc5_.findChildByName("owner_link");
            _loc7_ = _loc5_.findChildByName("bcw_icon");
            _loc4_ = _loc5_.findChildByName("temp_icon");
            if(_SafeStr_5889 == -12345678)
            {
               _loc6_.text = "${builder.catalog.title}";
               _loc5_.toolTipCaption = "";
               _loc3_.visible = false;
               if(_loc7_ != null)
               {
                  _loc7_.visible = true;
               }
               if(_loc4_ != null)
               {
                  _loc4_.visible = false;
               }
            }
            else if(_SafeStr_5889 == -12345679)
            {
               _loc6_.text = "${temp.catalog.title}";
               _loc5_.toolTipCaption = "";
               _loc3_.visible = false;
               if(_loc4_ != null)
               {
                  _loc4_.visible = true;
               }
               if(_loc7_ != null)
               {
                  _loc7_.visible = false;
               }
            }
            else
            {
               _loc6_.text = param2;
               _loc5_.toolTipCaption = _SafeStr_4549.localizations.getLocalization("infostand.profile.link.tooltip","");
               _loc5_.toolTipDelay = 100;
               _loc3_.visible = true;
               if(_loc7_ != null)
               {
                  _loc7_.visible = false;
               }
               if(_loc4_ != null)
               {
                  _loc4_.visible = false;
               }
            }
            showWindow("owner_region",true);
            showWindow("owner_spacer",true);
         }
         updateWindow();
      }
      
      private function set expiration(param1:int) : void
      {
         var _loc2_:_SafeCls_1728 = _SafeStr_4641.getListItemByName("expiration_text");
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_4549.localizations.registerParameter("infostand.rent.expiration","time",FriendlyTime.getFriendlyTime(_SafeStr_4549.handler.container.localization,param1));
         _loc2_.visible = param1 >= 0 && _SafeStr_5889 == _SafeStr_4549.handler.container.sessionDataManager.userId;
         updateWindow();
      }
      
      protected function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc4_:RoomWidgetMessage = null;
         var _loc5_:String = null;
         var _loc3_:String = null;
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         switch(_loc2_.name)
         {
            case "rotate":
               _loc5_ = "RWFUAM_ROTATE";
               break;
            case "move":
               _loc5_ = "RWFAM_MOVE";
               break;
            case "pickup":
               if(_pickupMode == 2)
               {
                  _loc5_ = "RWFAM_PICKUP";
               }
               else
               {
                  _loc5_ = "RWFAM_EJECT";
               }
               _SafeStr_4549.close();
               break;
            case "save_branding_configuration":
               if(_SafeStr_4549.handler.container.sessionDataManager.hasSecurity(4))
               {
                  _loc5_ = "RWFAM_SAVE_STUFF_DATA";
                  _loc3_ = getVisibleAdFurnitureExtraParams();
                  break;
               }
            case "use":
               _loc5_ = "RWFAM_USE";
               break;
            case "wired_inspect":
               _loc5_ = "RWFAM_WIRED_INSPECT";
         }
         if(_loc5_ != null)
         {
            _loc4_ = new RoomWidgetFurniActionMessage(_loc5_,_SafeStr_4549.furniData.id,_SafeStr_4549.furniData.category,_SafeStr_4549.furniData.purchaseOfferId,_loc3_);
            _SafeStr_4549.messageListener.processWidgetMessage(_loc4_);
         }
      }
      
      private function onGroupInfoClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetGetBadgeDetailsMessage(false,_SafeStr_4549.furniData.groupId));
      }
      
      protected function onCatalogButtonClicked(param1:WindowMouseEvent) : void
      {
         if(_catalog != null)
         {
            _catalog.openCatalogPageByOfferId(_SafeStr_4549.furniData.purchaseOfferId,"NORMAL");
            if(_habboTracking && !_habboTracking.disposed)
            {
               _habboTracking.trackGoogle("infostandCatalogButton","offer",_SafeStr_4549.furniData.purchaseOfferId);
            }
         }
      }
      
      protected function onBcPlaceMoreButtonClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.requestItemToMover();
      }
      
      protected function onOwnerRegion(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_5889 == -12345678)
            {
               if(_SafeStr_4549.furniData.availableForBuildersClub && _SafeStr_4549.furniData.purchaseOfferId >= 0)
               {
                  _catalog.openCatalogPageByOfferId(_SafeStr_4549.furniData.purchaseOfferId,"BUILDERS_CLUB");
               }
               else
               {
                  _SafeStr_4549.handler.container.catalog.toggleBuilderCatalog();
               }
            }
            else if(_SafeStr_5889 != -12345679)
            {
               _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetOpenProfileMessage("RWOPEM_OPEN_USER_PROFILE",_SafeStr_5889,"infoStand_furniView"));
            }
         }
         if(param1.type == "WME_OUT")
         {
            IIconWindow(IRegionWindow(param1.target).findChildByName("owner_link")).style = 21;
         }
         if(param1.type == "WME_OVER")
         {
            IIconWindow(IRegionWindow(param1.target).findChildByName("owner_link")).style = 22;
         }
      }
      
      protected function updateWindow() : void
      {
         if(_SafeStr_4641 == null || _SafeStr_4558 == null || _SafeStr_4566 == null)
         {
            return;
         }
         _SafeStr_4641.arrangeListItems();
         _SafeStr_4566.width = _SafeStr_4566.scrollableRegion.width;
         _SafeStr_4641.height = _SafeStr_4641.scrollableRegion.height;
         _SafeStr_4558.height = _SafeStr_4641.height + 20;
         _window.width = Math.max(_SafeStr_4558.width,_SafeStr_4566.width);
         _window.height = _window.scrollableRegion.height;
         if(_SafeStr_4558.width < _SafeStr_4566.width)
         {
            _SafeStr_4558.x = _window.width - _SafeStr_4558.width;
            _SafeStr_4566.x = 0;
         }
         else
         {
            _SafeStr_4566.x = _window.width - _SafeStr_4566.width;
            _SafeStr_4558.x = 0;
         }
         if(_SafeStr_4991 != null)
         {
            _SafeStr_4991.x = _SafeStr_4558.x;
         }
         _SafeStr_4549.refreshContainer();
      }
      
      private function set spacerColor(param1:uint) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4558.findChildByName("images_spacer");
         var _loc2_:_SafeCls_1728 = _SafeStr_4558.findChildByName("owner_spacer");
         var _loc5_:_SafeCls_1728 = _SafeStr_4558.findChildByName("group_details_spacer");
         var _loc4_:_SafeCls_1728 = _SafeStr_4558.findChildByName("furni_details_spacer");
         if(_loc3_ != null)
         {
            _loc3_.color = param1;
         }
         if(_loc2_ != null)
         {
            _loc2_.color = param1;
         }
         if(_loc5_ != null)
         {
            _loc5_.color = param1;
         }
         if(_loc4_ != null)
         {
            _loc4_.color = param1;
         }
      }
      
      public function update(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         if(_SafeStr_4558 != null)
         {
            if(_SafeCls_1824.isBuilderClubId(param1.id))
            {
               _SafeStr_4558.color = 3349504;
               spacerColor = 4283710744;
            }
            else if(_SafeCls_1824.isTempId(param1.id))
            {
               _SafeStr_4558.color = 1321796;
               spacerColor = 4281289835;
            }
            else
            {
               _SafeStr_4558.color = 4013373;
               spacerColor = 4281545523;
            }
         }
         var _loc10_:IRoomSession = _SafeStr_4549.handler.container.roomSession;
         var _loc4_:Boolean = _loc10_ != null && _loc10_.playTestMode;
         var _loc8_:Boolean = _loc10_ != null && _SafeStr_4549.handler.container.roomEngine.activeRoomHasFreeFurniMovementsMode;
         name = param1.name;
         description = param1.description;
         furniImage = param1.image;
         expiration = param1.expiration;
         isNft = param1.isNft;
         if(_SafeCls_1824.isBuilderClubId(param1.id))
         {
            setOwnerInfo(-12345678,param1.ownerName);
         }
         else if(_SafeCls_1824.isTempId(param1.id))
         {
            setOwnerInfo(-12345679,param1.ownerName);
         }
         else
         {
            setOwnerInfo(param1.ownerId,param1.ownerName);
         }
         var _loc3_:Boolean = false;
         var _loc7_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc2_:Boolean = false;
         if(_loc8_ || !_loc4_ && (param1.roomControllerLevel >= 1 || param1.isOwner || param1.isRoomOwner || param1.isAnyRoomController))
         {
            _loc3_ = true;
            _loc7_ = !param1.isWallItem;
         }
         if(param1.isAnyRoomController)
         {
            _loc9_ = true;
         }
         var _loc11_:Boolean = param1.roomControllerLevel >= 1;
         var _loc5_:Boolean = _SafeStr_4549.config.getBoolean("infostand.use.button.enabled");
         if(_loc5_)
         {
            if(param1.usagePolicy == 2)
            {
               _loc2_ = true;
            }
            if(!_loc4_ && (param1.usagePolicy == 1 && _loc11_ || param1.extraParam == "RWEIEP_JUKEBOX" && _loc11_ || param1.extraParam == "RWEIEP_USABLE_PRODUCT" && _loc11_))
            {
               _loc2_ = true;
            }
            if(_loc8_)
            {
               _loc2_ = true;
            }
         }
         updatePickupMode(param1,_loc4_);
         showButton("move",_loc3_);
         showButton("rotate",_loc7_);
         showButton("use",_loc2_);
         showButton("wired_inspect",!_loc4_ && _SafeStr_4549.handler.container.userDefinedRoomEvents.showInspectButton());
         showAdFurnitureDetails(_loc9_);
         showGroupInfo(param1.groupId > 0);
         updatePurchaseButtonVisibility(param1.isOwner,param1.expiration >= 0,param1.purchaseOfferId >= 0,param1.rentOfferId >= 0,param1.purchaseCouldBeUsedForBuyout,param1.rentCouldBeUsedForBuyout,param1.bcOfferId >= 0 && param1.availableForBuildersClub && _catalog.canPlaceWithBC());
         showLimitedItem(param1.stuffData.uniqueSerialNumber > 0,param1.stuffData);
         showRarityItem(param1.stuffData.rarityLevel >= 0,param1.stuffData);
         var _loc6_:_SafeCls_2302 = getFurnitureData(_SafeStr_4549.furniData);
         showChestData(_loc6_ != null && _loc6_.category == 24,_loc6_ != null && _loc6_.category == 25,param1.stuffData);
         _SafeStr_4566.visible = _loc3_ || _loc7_ || _pickupMode != 0 || _loc2_;
         updateCustomVarsWindow();
         updateWindow();
      }
      
      private function updateCustomVarsWindow() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         if(_SafeStr_4991 == null || _SafeStr_4549.furniData == null)
         {
            return;
         }
         var _loc6_:IRoomObject = getRoomObject(_SafeStr_4549.furniData.id);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc3_:Array = _loc6_.getModel().getStringArray("furniture_custom_variables");
         _SafeStr_4991.visible = _loc3_ != null && _loc3_.length > 0;
         if(!_SafeStr_4991.visible)
         {
            return;
         }
         var _loc5_:IItemListWindow = _SafeStr_4991.findChildByName("variable_list") as IItemListWindow;
         _loc5_.destroyListItems();
         var _loc4_:_SafeCls_481 = _loc6_.getModel().getStringToStringMap("furniture_data");
         for each(var _loc2_ in _loc3_)
         {
            _loc1_ = _SafeStr_10135.clone() as _SafeCls_1828;
            _loc1_.name = _loc2_;
            _loc1_.findChildByName("name").caption = _loc2_;
            _loc1_.findChildByName("value").caption = _loc4_[_loc2_];
            _loc5_.addListItem(_loc1_);
         }
      }
      
      private function updatePickupMode(param1:RoomWidgetFurniInfoUpdateEvent, param2:Boolean) : void
      {
         _pickupMode = 0;
         if(!param2)
         {
            if(param1.isOwner || param1.isAnyRoomController)
            {
               _pickupMode = 2;
            }
            else if(param1.isRoomOwner || param1.roomControllerLevel >= 3)
            {
               _pickupMode = 1;
            }
            if(param1.isStickie)
            {
               _pickupMode = 0;
            }
         }
         showButton("pickup",_pickupMode != 0);
         localizePickupButton(_pickupMode);
      }
      
      private function localizePickupButton(param1:int) : void
      {
         if(_SafeStr_4566 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _SafeStr_4566.getListItemByName("pickup");
         if(_loc2_ != null)
         {
            if(param1 == 1)
            {
               _loc2_.caption = "${infostand.button.eject}";
            }
            else
            {
               _loc2_.caption = "${infostand.button.pickup}";
            }
         }
      }
      
      private function createAdElement(param1:String, param2:String) : void
      {
         var _loc4_:XmlAsset = null;
         var _loc5_:_SafeCls_1828 = null;
         var _loc6_:_SafeCls_1728 = null;
         var _loc3_:_SafeCls_1728 = null;
         if(_SafeStr_4641 != null)
         {
            _loc4_ = _SafeStr_4549.assets.getAssetByName("furni_view_branding_element") as XmlAsset;
            if(_loc4_ != null)
            {
               _loc5_ = _SafeStr_4549.windowManager.buildFromXML(_loc4_.content as XML) as _SafeCls_1828;
               if(_loc5_ != null)
               {
                  _loc6_ = _loc5_.findChildByName("element_name");
                  if(_loc6_ != null)
                  {
                     _loc6_.caption = param1;
                  }
                  _loc3_ = _loc5_.findChildByName("element_value");
                  if(_loc3_ != null)
                  {
                     _loc3_.caption = param2;
                     _loc3_.addEventListener("WKE_KEY_DOWN",adElementKeyEventProc);
                  }
                  if(_loc6_ != null && _loc3_ != null)
                  {
                     _SafeStr_4641.addListItem(_loc5_);
                  }
               }
            }
         }
      }
      
      private function getAdFurnitureExtraParams() : _SafeCls_481
      {
         var _loc5_:String = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         var _loc7_:String = null;
         var _loc6_:String = null;
         var _loc1_:_SafeCls_481 = new _SafeCls_481();
         if(_SafeStr_4549 != null)
         {
            _loc5_ = _SafeStr_4549.furniData.extraParam.substr("RWEIEP_BRANDING_OPTIONS".length);
            _loc3_ = _loc5_.split("\t");
            if(_loc3_ != null)
            {
               for each(var _loc2_ in _loc3_)
               {
                  _loc4_ = _loc2_.split("=",2);
                  if(_loc4_ != null && _loc4_.length == 2)
                  {
                     _loc7_ = _loc4_[0];
                     _loc6_ = _loc4_[1];
                     _loc1_.add(_loc7_,_loc6_);
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function getVisibleAdFurnitureExtraParams() : String
      {
         var _loc2_:Array = null;
         var _loc7_:_SafeCls_1728 = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc5_:String = null;
         var _loc4_:String = null;
         var _loc1_:String = "";
         if(_SafeStr_4558 != null)
         {
            _loc2_ = [];
            _SafeStr_4558.groupChildrenWithTag("branding_element",_loc2_,-1);
            if(_loc2_.length > 0)
            {
               for each(var _loc6_ in _loc2_)
               {
                  _loc7_ = _loc6_.findChildByName("element_name");
                  _loc3_ = _loc6_.findChildByName("element_value");
                  if(_loc7_ != null && _loc3_ != null)
                  {
                     _loc5_ = trimAdFurnitureExtramParam(_loc7_.caption);
                     _loc4_ = trimAdFurnitureExtramParam(_loc3_.caption);
                     _loc1_ += _loc5_ + "=" + _loc4_ + "\t";
                  }
               }
            }
         }
         return _loc1_;
      }
      
      private function trimAdFurnitureExtramParam(param1:String) : String
      {
         if(param1 != null)
         {
            if(param1.indexOf("\t") != -1)
            {
               return param1.replace("\t","");
            }
         }
         return param1;
      }
      
      private function showAdFurnitureDetails(param1:Boolean) : void
      {
         var _loc5_:String = null;
         var _loc8_:_SafeCls_481 = null;
         var _loc9_:String = null;
         if(_SafeStr_4549 == null || _SafeStr_4558 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1728 = _SafeStr_4558.findChildByName("furni_details_spacer");
         if(_loc4_ != null)
         {
            _loc4_.visible = param1;
         }
         var _loc2_:Array = [];
         _SafeStr_4558.groupChildrenWithTag("branding_element",_loc2_,-1);
         if(_loc2_.length > 0)
         {
            for each(var _loc6_ in _loc2_)
            {
               _SafeStr_4558.removeChild(_loc6_);
               _loc6_.dispose();
            }
         }
         var _loc3_:Boolean = false;
         var _loc7_:_SafeCls_1728 = _SafeStr_4558.findChildByName("furni_details_text") as ITextWindow;
         if(_loc7_ != null)
         {
            _loc7_.visible = param1;
            _loc5_ = "id: " + _SafeStr_4549.furniData.id;
            _loc8_ = getAdFurnitureExtraParams();
            if(_loc8_.length > 0)
            {
               _loc3_ = true;
               for each(var _loc10_ in _loc8_.getKeys())
               {
                  _loc9_ = _loc8_.getValue(_loc10_);
                  createAdElement(_loc10_,_loc9_);
               }
            }
            _loc7_.caption = _loc5_;
         }
         showButton("save_branding_configuration",_loc3_);
      }
      
      private function showGroupInfo(param1:Boolean) : void
      {
         showWindow("group_details_spacer",param1);
         showWindow("group_details_container",param1);
         showWindow("group_badge_image",false);
         showWindow("group_name",false);
      }
      
      private function showWindow(param1:String, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_4558.findChildByName(param1);
         if(_loc3_)
         {
            _loc3_.visible = param2;
         }
      }
      
      private function adElementKeyEventProc(param1:_SafeCls_1884 = null, param2:_SafeCls_1728 = null) : void
      {
      }
      
      protected function showButton(param1:String, param2:Boolean) : void
      {
         if(_SafeStr_4566 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = _SafeStr_4566.getListItemByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
            _SafeStr_4566.arrangeListItems();
         }
      }
      
      private function updatePurchaseButtonVisibility(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean) : void
      {
         var _loc12_:Boolean = false;
         var _loc10_:Boolean = param1 && param2;
         var _loc9_:Boolean = _loc10_ && param6;
         var _loc11_:Boolean = _loc10_ && param5;
         var _loc13_:Boolean = !_loc10_ && param3;
         var _loc15_:Boolean = param7 && _SafeStr_4549.config.getBoolean("infostand.place_more.enabled");
         var _loc14_:Boolean = !_loc10_ && param4;
         if(_SafeStr_7238 != null)
         {
            _SafeStr_7238.visible = _loc15_;
            if(!_loc12_)
            {
               _loc12_ = _loc15_;
            }
         }
         if(_SafeStr_4918 != null)
         {
            _SafeStr_4918.visible = _loc13_;
            if(!_loc12_)
            {
               _loc12_ = _loc13_;
            }
         }
         if(_SafeStr_4904 != null)
         {
            _SafeStr_4904.visible = _loc14_;
            if(!_loc12_)
            {
               _loc12_ = _loc14_;
            }
         }
         if(_SafeStr_4906 != null)
         {
            _SafeStr_4906.visible = _loc9_;
            if(!_loc12_)
            {
               _loc12_ = _loc9_;
            }
         }
         if(_SafeStr_4885 != null)
         {
            _SafeStr_4885.visible = _loc11_;
            if(!_loc12_)
            {
               _loc12_ = _loc11_;
            }
         }
         var _loc8_:IItemListWindow = _SafeStr_4641.getListItemByName("purchase_buttons") as IItemListWindow;
         if(_loc8_ != null)
         {
            _loc8_.arrangeListItems();
            _loc8_.visible = _loc12_;
         }
         _SafeStr_4641.arrangeListItems();
      }
      
      public function set groupName(param1:String) : void
      {
         var _loc2_:_SafeCls_1728 = _SafeStr_4558.findChildByName("group_name");
         if(_loc2_)
         {
            _loc2_.caption = param1;
            _loc2_.visible = true;
         }
      }
      
      private function showLimitedItem(param1:Boolean, param2:IStuffData) : void
      {
         var _loc3_:_SafeCls_2270 = null;
         var _loc4_:ILimitedItemPreviewOverlayWidget = null;
         var _loc6_:_SafeCls_1828 = _SafeStr_4558.findChildByName("unique_item_background_container") as _SafeCls_1828;
         var _loc5_:_SafeCls_1828 = _SafeStr_4558.findChildByName("unique_item_overlay_container") as _SafeCls_1828;
         if(!_loc6_ || !_loc5_)
         {
            return;
         }
         if(!param1)
         {
            _loc6_.visible = false;
            _loc5_.visible = false;
         }
         else
         {
            _loc6_.visible = true;
            _loc5_.visible = true;
            _loc3_ = _SafeCls_2270(_loc5_.findChildByName("unique_item_plaque_widget"));
            _loc4_ = ILimitedItemPreviewOverlayWidget(_loc3_.widget);
            _loc4_.serialNumber = param2.uniqueSerialNumber;
            _loc4_.seriesSize = param2.uniqueSeriesSize;
         }
      }
      
      private function showChestData(param1:Boolean, param2:Boolean, param3:IStuffData) : void
      {
         if(_SafeStr_4558.findChildByName("wired_chest_elements") == null)
         {
            return;
         }
         var _loc6_:MapStuffData = param3 as MapStuffData;
         if(!param1 && !param2 || _loc6_ == null)
         {
            _SafeStr_4558.findChildByName("wired_chest_elements").visible = false;
            _SafeStr_4558.findChildByName("name_extra_text").visible = false;
            _SafeStr_4558.findChildByName("chest_item_count").visible = false;
            return;
         }
         var _loc7_:Boolean = _loc6_.getValue("is_wired_enabled") == "1";
         _SafeStr_4558.findChildByName("wired_chest_elements").visible = _loc7_;
         if(_loc7_)
         {
            _SafeStr_4558.findChildByName("locked_icon").visible = _loc6_.getValue("locked") == "1";
         }
         var _loc4_:ITextWindow = _SafeStr_4558.findChildByName("name_extra_text") as ITextWindow;
         _loc4_.visible = param3.chestName != "";
         if(param3.chestName != "")
         {
            _loc4_.text = param3.chestName;
         }
         var _loc5_:ITextWindow = _SafeStr_4558.findChildByName("chest_item_count") as ITextWindow;
         _loc5_.visible = true;
         var _loc8_:String = "infostand.chest_contents." + (param1 ? "furni" : "coin");
         _loc5_.text = _SafeStr_4549.localizations.getLocalizationWithParams(_loc8_,"","amount",_loc6_.getValue("contents_count"));
      }
      
      private function showRarityItem(param1:Boolean, param2:IStuffData) : void
      {
         var _loc3_:_SafeCls_2270 = null;
         var _loc4_:IRarityItemPreviewOverlayWidget = null;
         var _loc5_:_SafeCls_1828 = _SafeStr_4558.findChildByName("rarity_item_overlay_container") as _SafeCls_1828;
         if(!_loc5_)
         {
            return;
         }
         if(!param1)
         {
            _loc5_.visible = false;
         }
         else
         {
            _loc5_.visible = true;
            _loc3_ = _SafeCls_2270(_loc5_.findChildByName("rarity_item_overlay_widget"));
            _loc4_ = IRarityItemPreviewOverlayWidget(_loc3_.widget);
            _loc4_.rarityLevel = param2.rarityLevel;
         }
      }
      
      public function set groupBadgeId(param1:String) : void
      {
         var _loc3_:_SafeCls_2270 = _SafeStr_4558.findChildByName("group_badge_image") as _SafeCls_2270;
         var _loc2_:_SafeCls_2654 = _loc3_.widget as _SafeCls_2654;
         _loc2_.badgeId = param1;
         _loc2_.groupId = _SafeStr_4549.furniData.groupId;
         _loc3_.visible = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1824 = "_-Q1B"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4641 = "_-42t"
 * @identifier _SafeStr_4885 = "_-w1I"
 * @identifier _SafeStr_4904 = "_-J2n"
 * @identifier _SafeStr_4906 = "_-RN"
 * @identifier _SafeStr_4918 = "_-01N"
 * @identifier _SafeStr_4991 = "_-lg"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_7238 = "_-4Z"
 * @identifier _SafeStr_10135 = "_-gE"
 * @identifier _SafeStr_10372 = "_-314"
 * @identifier _SafeStr_11158 = "_-m1y"
 * @identifier _SafeStr_11307 = "_-xy"
 * @identifier _SafeStr_11360 = "_-OS"
 * @identifier _SafeStr_11395 = "_-t1r"
 */
