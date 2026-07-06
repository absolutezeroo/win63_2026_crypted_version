package com.sulake.habbo.inventory.trading
{
   import _SafePkg_2651._SafeCls_3581;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconButtonWindow;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.inventory.ItemPopupCtrl;
   import com.sulake.habbo.inventory.Util;
   import com.sulake.habbo.inventory.collectibles.CollectibleGroupedItem;
   import com.sulake.habbo.inventory.items.CreditTradingItem;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.sound.events.SongInfoReceivedEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class TradingView implements IInventoryView, _SafeCls_1739
   {
      
      private static const COLOR_LOCKED:uint = 4284532064;
      
      private static const COLOR_UNLOCKED:uint = 2577770;
      
      public static const ALERT_SCAM:int = 0;
      
      public static const ALERT_OTHER_CANCELLED:int = 1;
      
      public static const ALERT_ALREADY_OPEN:int = 2;
      
      private static const TRADE_UI_SPACING:int = 7;
      
      private var _SafeStr_4561:TradingModel;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_6090:ItemPopupCtrl;
      
      private var _soundManager:_SafeCls_95;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5208:Boolean;
      
      private var _SafeStr_4611:_SafeCls_1828;
      
      private var _windowMin:_SafeCls_1828;
      
      private var _SafeStr_4902:Timer;
      
      private var _SafeStr_6096:GroupItem;
      
      private var _SafeStr_5107:Boolean;
      
      private var _waitingSongInfo:Array = [];
      
      public function TradingView(param1:TradingModel, param2:_SafeCls_63, param3:_SafeCls_76, param4:IRoomEngine, param5:_SafeCls_85, param6:_SafeCls_95)
      {
         super();
         _SafeStr_4561 = param1;
         _windowManager = param2;
         _localization = param5;
         _SafeStr_5517 = param3;
         _roomEngine = param4;
         _soundManager = param6;
         _SafeStr_5208 = false;
         var _loc8_:_SafeCls_1742 = _SafeStr_5517.getAssetByName("item_popup_xml");
         var _loc7_:XmlAsset = XmlAsset(_loc8_);
         var _loc9_:_SafeCls_1828 = _windowManager.buildFromXML(_loc7_.content as XML) as _SafeCls_1828;
         _loc9_.visible = false;
         _SafeStr_6090 = new ItemPopupCtrl(_loc9_,_SafeStr_5517,_windowManager,_SafeStr_4561.getInventory());
         _soundManager.events.addEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
      }
      
      public static function updateItemsGrid(param1:IItemGridWindow, param2:_SafeCls_481, param3:_SafeCls_481 = null) : void
      {
         var _loc4_:GroupItem = null;
         var _loc8_:CollectibleGroupedItem = null;
         var _loc7_:_SafeCls_1828 = null;
         var _loc5_:int = 0;
         var _loc6_:uint = 0;
         while(_loc6_ < param2.length)
         {
            _loc4_ = param2.getWithIndex(_loc6_) as GroupItem;
            _loc7_ = param1.getGridItemAt(_loc6_) as _SafeCls_1828;
            if(_loc7_)
            {
               _loc7_.id = _loc6_;
               while(_loc7_.numChildren > 0)
               {
                  _loc7_.removeChildAt(0);
               }
               _loc7_.addChild(fixItemWindow(_loc4_.window));
               _loc4_.window.id = _loc6_;
               _loc4_.removeIntervalProcedure();
            }
            _loc6_++;
         }
         if(param3 != null)
         {
            _loc5_ = int(_loc6_);
            while(_loc6_ < _loc5_ + param3.length)
            {
               _loc8_ = param3.getWithIndex(_loc6_ - _loc5_) as CollectibleGroupedItem;
               _loc7_ = param1.getGridItemAt(_loc6_) as _SafeCls_1828;
               if(_loc7_)
               {
                  _loc7_.id = _loc6_;
                  while(_loc7_.numChildren > 0)
                  {
                     _loc7_.removeChildAt(0);
                  }
                  _loc7_.addChild(fixItemWindow(_loc8_.window));
                  _loc8_.window.id = _loc6_;
                  _loc8_.removeIntervalProcedure();
               }
               _loc6_++;
            }
         }
         while(_loc6_ < param1.numGridItems)
         {
            _loc7_ = param1.getGridItemAt(_loc6_) as _SafeCls_1828;
            if(_loc7_)
            {
               _loc7_.id = _loc6_;
               _loc7_.removeChildAt(0);
               _loc7_.invalidate();
            }
            _loc6_++;
         }
      }
      
      private static function fixItemWindow(param1:_SafeCls_1828) : _SafeCls_1828
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_1728 = null;
         param1.height = 40;
         param1.width = 40;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc3_ = param1.getChildAt(_loc2_);
            _loc3_.rectangle = new Rectangle(0,0,40,40);
            _loc2_++;
         }
         return param1;
      }
      
      public static function thumbEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728, param3:Boolean, param4:ITradingModel, param5:_SafeCls_481, param6:_SafeCls_481, param7:_SafeCls_481, param8:_SafeCls_481, param9:ItemPopupCtrl, param10:_SafeCls_85, param11:_SafeCls_95 = null, param12:Array = null) : void
      {
         var _loc15_:GroupItem = null;
         var _loc20_:CollectibleGroupedItem = null;
         var _loc13_:FurnitureItem = null;
         var _loc18_:int = 0;
         var _loc23_:IProductDisplayInfo = null;
         var _loc22_:String = null;
         var _loc19_:CreditTradingItem = null;
         var _loc14_:BitmapData = null;
         var _loc21_:String = null;
         var _loc17_:FurnitureItem = null;
         var _loc16_:Date = null;
         if(param3 && param1.type == "WME_CLICK")
         {
            param4.requestRemoveItemFromTrading(param2.id);
         }
         if(param1.type == "WME_OVER")
         {
            if(param3)
            {
               _loc18_ = int(param5.length);
               if(param2.id >= _loc18_ && param6 != null)
               {
                  _loc20_ = param6.getWithIndex(param2.id - _loc18_);
               }
               else
               {
                  _loc15_ = param5.getWithIndex(param2.id);
               }
            }
            else
            {
               _loc18_ = int(param7.length);
               if(param2.id >= _loc18_ && param8 != null)
               {
                  _loc20_ = param8.getWithIndex(param2.id - _loc18_);
               }
               else
               {
                  _loc15_ = param7.getWithIndex(param2.id);
               }
            }
            if(_loc20_ != null)
            {
               _loc23_ = _loc20_.renderableItem;
               _loc22_ = param4.getInventory().catalog.collectorHub.getProductName(_loc23_);
               param9.updateContent(param2 as _SafeCls_1828,_loc22_,null,_loc23_);
               param9.show();
               return;
            }
            if(_loc15_ == null)
            {
               return;
            }
            _loc19_ = _loc15_ as CreditTradingItem;
            if(_loc19_ != null && !param3)
            {
               param9.updateContent(param2 as _SafeCls_1828,_loc19_.getItemTooltipText(),_loc19_.getItemIcon(),null,null,2,false);
               param9.show();
               return;
            }
            _loc13_ = _loc15_.peek();
            if(_loc13_ == null)
            {
               return;
            }
            _loc14_ = param4.getInventory().getItemImage(_loc13_);
            if(!_loc13_.isWallItem)
            {
               _loc21_ = "${roomItem.name." + _loc13_.type + "}";
            }
            else
            {
               _loc21_ = "${wallItem.name." + _loc13_.type + "}";
            }
            if(_loc13_.category == 6)
            {
               _loc21_ = "${poster_" + _loc13_.stuffData.getLegacyString() + "_name}";
            }
            if(_loc13_.category == 10)
            {
               _loc17_ = _loc13_ as FurnitureItem;
               _loc16_ = new Date(_loc17_.creationYear,_loc17_.creationMonth - 1,_loc17_.creationDay);
               _loc21_ = param10.getLocalization("roomItem.name." + _loc13_.type) + " " + _loc16_.toLocaleDateString();
            }
            if(_loc13_.category == 8 && param11 != null && param12 != null)
            {
               _loc21_ = getTraxSongFurniName(param10,param11,param12,_loc15_,_loc21_,true,param2.id,param3);
            }
            param9.updateContent(param2 as _SafeCls_1828,_loc21_,_loc14_,null,_loc15_.peek().stuffData,2,isExternalImagetype(param4.getInventory(),_loc13_));
            param9.show();
         }
         else if(param1.type == "WME_OUT")
         {
            param9.hideDelayed();
         }
      }
      
      private static function isExternalImagetype(param1:HabboInventory, param2:FurnitureItem) : Boolean
      {
         if(!param1)
         {
            return false;
         }
         var _loc3_:_SafeCls_2302 = param1.getFurnitureData(param2.type,"i");
         return _loc3_ && _loc3_.isExternalImageType;
      }
      
      private static function getTraxSongFurniName(param1:_SafeCls_85, param2:_SafeCls_95, param3:Array, param4:GroupItem, param5:String, param6:Boolean, param7:int = -1, param8:Boolean = false) : String
      {
         var _loc9_:_SafeCls_2039 = param4.peek();
         var _loc10_:ISongInfo = param2.musicController.getSongInfo(_loc9_.extra);
         if(_loc10_ != null)
         {
            param1.registerParameter("songdisc.info","name",_loc10_.name);
            param1.registerParameter("songdisc.info","author",_loc10_.creator);
            param5 = param1.getLocalization("songdisc.info");
         }
         else if(param6)
         {
            if(param3.length > 0)
            {
               param3.pop();
               param3.pop();
               param3.pop();
            }
            param3.push(param7);
            param3.push(param4);
            param3.push(param8);
            param2.musicController.requestSongInfoWithoutSamples(_loc9_.extra);
         }
         return param5;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4611 && !_SafeStr_4611.disposed)
            {
               _SafeStr_4611.dispose();
               _SafeStr_4611 = null;
            }
            if(_SafeStr_4902)
            {
               _SafeStr_4902.removeEventListener("timer",timerEventHandler);
               _SafeStr_4902.stop();
               _SafeStr_4902 = null;
            }
            if(_SafeStr_6090 != null)
            {
               _SafeStr_6090.dispose();
               _SafeStr_6090 = null;
            }
            if(_soundManager)
            {
               if(_soundManager.events != null)
               {
                  _soundManager.events.removeEventListener("SIR_TRAX_SONG_INFO_RECEIVED",onSongInfoReceivedEvent);
               }
               _soundManager = null;
            }
            _waitingSongInfo = null;
            _SafeStr_4561 = null;
            _windowManager = null;
            _roomEngine = null;
            _localization = null;
            _SafeStr_5517 = null;
            _SafeStr_6096 = null;
            _SafeStr_5208 = false;
            _disposed = true;
         }
      }
      
      public function setup(param1:int, param2:Boolean, param3:int, param4:Boolean) : void
      {
         setMinimized(false);
         hideOwnUserNotification();
         hideOtherUserNotification();
         if(!param2 && !param4)
         {
            showInfoMessage("${inventory.trading.warning.both_accounts_disabled}");
            showOwnUserNotification("");
            showOtherUserNotification("");
         }
         else
         {
            if(!param2)
            {
               showOwnUserNotification("${inventory.trading.warning.own_account_disabled}");
            }
            if(!param4)
            {
               showOtherUserNotification("${inventory.trading.warning.others_account_disabled}");
            }
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(_SafeStr_4611 == null)
         {
            _SafeStr_4611 = createNormalWindow();
            showHighlightInfo(null);
         }
         if(_windowMin == null)
         {
            _windowMin = createMinimizedWindow();
         }
         if(!_SafeStr_5107)
         {
            resizeWindow(true);
            return _SafeStr_4611;
         }
         return _windowMin;
      }
      
      public function setMinimized(param1:Boolean = false) : void
      {
         _SafeStr_5107 = param1;
      }
      
      public function updateItemList(param1:int) : void
      {
         var _loc4_:Boolean = false;
         if(!_SafeStr_4611)
         {
            return;
         }
         _loc4_ = param1 == _SafeStr_4561.otherUserId;
         var _loc3_:_SafeCls_481 = _loc4_ ? _SafeStr_4561.otherUserItems : _SafeStr_4561.ownUserItems;
         var _loc5_:_SafeCls_481 = _loc4_ ? _SafeStr_4561.otherUserNftItems : _SafeStr_4561.ownUserNftItems;
         var _loc2_:IItemGridWindow = _loc4_ ? getOtherUsersItemGrid() : getOwnUsersItemGrid();
         updateItemsGrid(_loc2_,_loc3_,_loc5_);
         updateActionState();
      }
      
      public function clearItemLists() : void
      {
         var _loc3_:_SafeCls_1828 = null;
         var _loc2_:* = 0;
         var _loc1_:IItemGridWindow = null;
         _loc1_ = getOwnUsersItemGrid();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.numGridItems)
         {
            _loc3_ = _loc1_.getGridItemAt(_loc2_) as _SafeCls_1828;
            if(_loc3_)
            {
               _loc3_.id = _loc2_;
               _loc3_.removeChildAt(0);
            }
            _loc2_++;
         }
         _loc1_ = getOtherUsersItemGrid();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.numGridItems)
         {
            _loc3_ = _loc1_.getGridItemAt(_loc2_) as _SafeCls_1828;
            if(_loc3_)
            {
               _loc3_.id = _loc2_;
               _loc3_.removeChildAt(0);
            }
            _loc2_++;
         }
      }
      
      public function updateUserInterface() : void
      {
         var _loc2_:ITextWindow = null;
         var _loc1_:IStaticBitmapWrapperWindow = null;
         if(_SafeStr_4611)
         {
            updateActionState();
            _loc2_ = _SafeStr_4611.findChildByTag("OTHER_USER_NAME") as ITextWindow;
            if(_loc2_)
            {
               _loc2_.text = _SafeStr_4561.otherUserName;
            }
            _loc1_ = _SafeStr_4611.findChildByTag("OWN_USER_LOCK") as IStaticBitmapWrapperWindow;
            if(_loc1_)
            {
               _loc1_.assetUri = _SafeStr_4561.ownUserAccepts ? "inventory_trading_trading_locked_icon" : "inventory_trading_trading_unlocked_icon";
            }
            _loc1_ = _SafeStr_4611.findChildByTag("OTHER_USER_LOCK") as IStaticBitmapWrapperWindow;
            if(_loc1_)
            {
               _loc1_.assetUri = _SafeStr_4561.otherUserAccepts ? "inventory_trading_trading_locked_icon" : "inventory_trading_trading_unlocked_icon";
            }
         }
      }
      
      public function updateActionState() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1728 = null;
         if(_SafeStr_4611)
         {
            _loc1_ = _SafeStr_4611.findChildByName("button_accept");
            _loc2_ = _SafeStr_4611.findChildByName("button_cancel");
            if(_SafeStr_4561.getInventory().getBoolean("trading.warning.enabled"))
            {
               if(_SafeStr_4561.isCreditFurniPresent())
               {
                  showHighlightInfo(_localization.getLocalization("inventory.trading.warning.credits","inventory.trading.warning.credits"));
               }
               else
               {
                  showHighlightInfo(null);
               }
            }
            showSilverFeeInfo(_SafeStr_4561.requiredSilverFee,_SafeStr_4561.playerSilver,_SafeStr_4561.otherPlayerSilver);
            showOwnOfferInfo(_SafeStr_4561.ownUserNumItemsTotal,_SafeStr_4561.ownUserNumCredits);
            showOtherOfferInfo(_SafeStr_4561.otherUserNumItemsTotal,_SafeStr_4561.otherUserNumCredits);
            switch(int(_SafeStr_4561.state))
            {
               case 0:
                  if((_SafeStr_4561.otherHasAnyOffer || _SafeStr_4561.ownHasAnyOffer) && _SafeStr_4561.tradeFeeReached())
                  {
                     _loc1_.enable();
                  }
                  else
                  {
                     _loc1_.disable();
                  }
                  _loc1_.caption = "${inventory.trading.accept}";
                  break;
               case 1:
                  if((_SafeStr_4561.otherHasAnyOffer || _SafeStr_4561.ownHasAnyOffer) && _SafeStr_4561.tradeFeeReached())
                  {
                     _loc1_.enable();
                  }
                  else
                  {
                     _loc1_.disable();
                  }
                  _loc1_.caption = _SafeStr_4561.ownUserAccepts ? "${inventory.trading.modify}" : "${inventory.trading.accept}";
                  showInfoMessage("${inventory.trading.info.add}");
                  break;
               case 2:
                  _loc1_.disable();
                  _loc1_.caption = "${inventory.trading.countdown}";
                  showInfoMessage("${inventory.trading.info.confirm}");
                  break;
               case 3:
                  _loc1_.enable();
                  _loc1_.caption = "${inventory.trading.confirm}";
                  showInfoMessage("${inventory.trading.info.confirm}");
                  break;
               case 4:
                  _loc1_.disable();
                  showInfoMessage("${inventory.trading.info.waiting}");
                  break;
               case 5:
                  _loc1_.disable();
                  _loc1_.caption = "${inventory.trading.accept}";
                  showInfoMessage("${inventory.trading.info.confirm}");
                  break;
               case 6:
                  break;
               default:
                  throw new Error("Unknown trading progress state: \"" + _SafeStr_4561.state + "\"");
            }
            Util.disableButton(_loc2_,_SafeStr_4561.isConfirmingWeb3Trade());
         }
      }
      
      public function showInfoMessage(param1:String) : void
      {
         var _loc2_:ITextWindow = _SafeStr_4611.findChildByName("help_text") as ITextWindow;
         _loc2_.text = param1;
         _loc2_.visible = true;
      }
      
      private function showHighlightInfo(param1:String) : void
      {
         if(!_SafeStr_4611)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = _SafeStr_4611.findChildByName("info_border_highlighted");
         if(_loc3_)
         {
            _loc3_.visible = param1 != null;
         }
         var _loc2_:ITextWindow = _SafeStr_4611.findChildByName("info_text_highlighted") as ITextWindow;
         if(_loc2_)
         {
            _loc2_.visible = param1 != null;
            if(param1)
            {
               _loc2_.text = param1;
            }
         }
         resizeWindow();
      }
      
      private function showSilverFeeInfo(param1:int, param2:int, param3:int) : void
      {
         var _loc4_:String = null;
         silverFeeContainer.visible = _SafeStr_4561.isWeb3Trade();
         yourSilver.text = String(param2);
         otherSilver.text = String(param3);
         var _loc6_:int = param2 + param3;
         var _loc7_:String = param1 <= _loc6_ ? "000000" : "AC232A";
         silverProgress.text = "<font color=\"#" + _loc7_ + "\">" + _loc6_ + "</font>/" + param1;
         var _loc5_:Boolean = _SafeStr_4561.state == 0 || _SafeStr_4561.state == 1;
         Util.disableButton(feeMinusButton,param2 <= 0 || !_loc5_);
         Util.disableButton(feePlusButton,param2 + param3 >= param1 || param2 >= _SafeStr_4561.getInventory().catalog.getPurse().silverBalance || !_loc5_);
         if(_SafeStr_4561.isWeb3Trade())
         {
            _loc4_ = param1 <= 0 ? "inventory.trading.note_silver_fee_free_temporarily" : "inventory.trading.note_silver_fee";
            silverFeeInfoText.text = _localization.getLocalization(_loc4_);
         }
         resizeWindow();
      }
      
      private function resizeWindow(param1:Boolean = true) : void
      {
         Util.moveAllChildrenToColumn(_SafeStr_4611,7,!param1);
         _SafeStr_4611.height = Util.getLowestPoint(_SafeStr_4611);
         _SafeStr_4561.getInventory().view.resizeToFitContents();
      }
      
      private function showOwnOfferInfo(param1:int, param2:int) : void
      {
         showOfferInfo("content_text_1_a",param1,"content_text_1_b",param2,true);
      }
      
      private function showOtherOfferInfo(param1:int, param2:int) : void
      {
         showOfferInfo("content_text_2_a",param1,"content_text_2_b",param2,false);
      }
      
      private function showOfferInfo(param1:String, param2:int, param3:String, param4:int, param5:Boolean) : void
      {
         var _loc6_:ITextWindow = null;
         if(!_SafeStr_4561.getInventory().getBoolean("trading.warning.enabled"))
         {
            return;
         }
         _loc6_ = _SafeStr_4611.findChildByName(param1) as ITextWindow;
         if(_loc6_)
         {
            _localization.registerParameter("inventory.trading.info.itemcount","value",param2.toString());
            _loc6_.text = _localization.getLocalization("inventory.trading.info.itemcount");
         }
         _loc6_ = _SafeStr_4611.findChildByName(param3) as ITextWindow;
         if(_loc6_)
         {
            _localization.registerParameter("inventory.trading.info.creditvalue","value",param4.toString());
            _loc6_.text = _localization.getLocalization("inventory.trading.info.creditvalue");
         }
      }
      
      public function showOwnUserNotification(param1:String) : void
      {
         var _loc3_:ITextWindow = _SafeStr_4611.findChildByName("info_text_0") as ITextWindow;
         _loc3_.text = param1;
         _loc3_.visible = true;
         var _loc2_:IItemGridWindow = _SafeStr_4611.findChildByName("item_grid_0") as IItemGridWindow;
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
      }
      
      public function hideOwnUserNotification() : void
      {
         var _loc2_:ITextWindow = _SafeStr_4611.findChildByName("info_text_0") as ITextWindow;
         _loc2_.visible = false;
         var _loc1_:IItemGridWindow = _SafeStr_4611.findChildByName("item_grid_0") as IItemGridWindow;
         if(_loc1_)
         {
            _loc1_.visible = true;
         }
      }
      
      public function showOtherUserNotification(param1:String) : void
      {
         var _loc3_:ITextWindow = _SafeStr_4611.findChildByName("info_text_1") as ITextWindow;
         _loc3_.text = param1;
         _loc3_.visible = true;
         var _loc2_:IItemGridWindow = _SafeStr_4611.findChildByName("item_grid_1") as IItemGridWindow;
         if(_loc2_)
         {
            _loc2_.visible = false;
         }
      }
      
      public function hideOtherUserNotification() : void
      {
         var _loc2_:ITextWindow = _SafeStr_4611.findChildByName("info_text_1") as ITextWindow;
         _loc2_.visible = false;
         var _loc1_:IItemGridWindow = _SafeStr_4611.findChildByName("item_grid_1") as IItemGridWindow;
         if(_loc1_)
         {
            _loc1_.visible = true;
         }
      }
      
      public function alertTradeOpenFailed(param1:_SafeCls_3581) : void
      {
         var _loc2_:String = "inventory.trading.openfail." + param1.getParser().reason;
         _windowManager.registerLocalizationParameter(_loc2_,"otherusername",param1.getParser().otherUserName);
         _windowManager.simpleAlert("${inventory.trading.openfail.title}","${inventory.trading.openfail.caption}","${" + _loc2_ + "}");
      }
      
      public function alertPopup(param1:int) : void
      {
         switch(param1)
         {
            case 0:
               _windowManager.alert("${inventory.trading.notification.title}","${inventory.trading.warning.other_not_offering}",0,onTradingAlert);
               break;
            case 1:
               _windowManager.alert("${inventory.trading.notification.title}","${inventory.trading.info.closed}",0,onTradingAlert);
               break;
            case 2:
               _windowManager.alert("${inventory.trading.notification.title}","${inventory.trading.info.already_open}",0,onTradingAlert);
         }
      }
      
      public function showAlertNotification(param1:String, param2:String, param3:Function) : void
      {
         var title:String = param1;
         var description:String = param2;
         var callback:Function = param3;
         _windowManager.alert(title,description,0,callback ?? function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
         {
            param1.dispose();
         });
      }
      
      public function startConfirmCountdown() : void
      {
         if(_SafeStr_4902 == null)
         {
            _SafeStr_4902 = new Timer(1000,3);
            _SafeStr_4902.addEventListener("timer",timerEventHandler);
         }
         _SafeStr_4902.reset();
         _SafeStr_4902.repeatCount = 3;
         _SafeStr_4902.start();
         _windowManager.registerLocalizationParameter("inventory.trading.countdown","counter","3");
         updateUserInterface();
      }
      
      public function cancelConfirmCountdown() : void
      {
         if(_SafeStr_4902 != null)
         {
            _SafeStr_4902.reset();
         }
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc4_:GroupItem = null;
         var _loc6_:_SafeCls_481 = null;
         var _loc3_:Boolean = false;
         var _loc5_:* = 0;
         _loc6_ = _SafeStr_4561.ownUserItems;
         _loc3_ = false;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = _loc6_.getWithIndex(_loc5_) as GroupItem;
            if(_loc4_.iconCallbackId == param1)
            {
               _loc4_.iconImage = param2;
               _loc3_ = true;
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            updateItemList(_SafeStr_4561.ownUserId);
         }
         _loc6_ = _SafeStr_4561.otherUserItems;
         _loc3_ = false;
         _loc5_ = 0;
         while(_loc5_ < _loc6_.length)
         {
            _loc4_ = _loc6_[_loc5_] as GroupItem;
            if(_loc4_.iconCallbackId == param1)
            {
               _loc4_.iconImage = param2;
               _loc3_ = true;
            }
            _loc5_++;
         }
         if(_loc3_)
         {
            updateItemList(_SafeStr_4561.otherUserId);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function setSelection(param1:GroupItem) : void
      {
         removeSelection();
         if(param1)
         {
            _SafeStr_6096 = param1;
            _SafeStr_6096.isSelected = true;
         }
      }
      
      public function removeSelection() : void
      {
         if(_SafeStr_6096)
         {
            _SafeStr_6096.isSelected = false;
            _SafeStr_6096 = null;
         }
      }
      
      public function onTradingAlert(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK")
         {
            param1.dispose();
         }
      }
      
      protected function getOwnUsersItemGrid() : IItemGridWindow
      {
         return _SafeStr_4611.findChildByTag("OWN_USER_GRID") as IItemGridWindow;
      }
      
      protected function getOtherUsersItemGrid() : IItemGridWindow
      {
         return _SafeStr_4611.findChildByTag("OTHER_USER_GRID") as IItemGridWindow;
      }
      
      private function createNormalWindow() : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc5_:* = 0;
         var _loc4_:IItemGridWindow = null;
         var _loc1_:XML = XmlAsset(_SafeStr_5517.getAssetByName("inventory_trading_xml")).content as XML;
         var _loc6_:_SafeCls_1828 = _windowManager.buildFromXML(_loc1_) as _SafeCls_1828;
         _loc4_ = _loc6_.findChildByTag("OWN_USER_GRID") as IItemGridWindow;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.numGridItems)
         {
            _loc2_ = _loc4_.getGridItemAt(_loc5_);
            _loc2_.id = _loc5_;
            _loc2_.procedure = ownThumbEventProc;
            _loc2_.addEventListener("WME_OVER",ownThumbEventProc);
            _loc2_.addEventListener("WME_OUT",ownThumbEventProc);
            _loc5_++;
         }
         _loc4_ = _loc6_.findChildByTag("OTHER_USER_GRID") as IItemGridWindow;
         _loc5_ = 0;
         while(_loc5_ < _loc4_.numGridItems)
         {
            _loc2_ = _loc4_.getGridItemAt(_loc5_);
            _loc2_.id = _loc5_;
            _loc2_.procedure = othersThumbEventProc;
            _loc2_.addEventListener("WME_OVER",othersThumbEventProc);
            _loc2_.addEventListener("WME_OUT",othersThumbEventProc);
            _loc5_++;
         }
         _loc6_.procedure = windowEventProc;
         return _loc6_;
      }
      
      private function createMinimizedWindow() : _SafeCls_1828
      {
         var _loc1_:XML = XmlAsset(_SafeStr_5517.getAssetByName("inventory_trading_minimized_xml")).content as XML;
         var _loc2_:_SafeCls_1828 = _windowManager.buildFromXML(_loc1_) as _SafeCls_1828;
         _loc2_.procedure = windowMininizedEventProc;
         return _loc2_;
      }
      
      private function windowMininizedEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "button_continue":
                  _SafeStr_4561.requestFurniViewOpen();
                  break;
               case "button_cancel":
                  _SafeStr_4561.requestCancelTrading();
            }
         }
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "button_accept":
                  switch(int(_SafeStr_4561.state) - 1)
                  {
                     case 0:
                        if(_SafeStr_4561.otherUserItems.length == 0 && _SafeStr_4561.otherUserNftItems.length == 0 && !_SafeStr_4561.ownUserAccepts)
                        {
                           alertPopup(0);
                        }
                        if(_SafeStr_4561.ownUserAccepts)
                        {
                           _SafeStr_4561.requestUnacceptTrading();
                           break;
                        }
                        _SafeStr_4561.requestAcceptTrading();
                        break;
                     case 2:
                        param2.disable();
                        _SafeStr_4561.requestConfirmAcceptTrading();
                  }
                  break;
               case "button_cancel":
                  switch(int(_SafeStr_4561.state) - 1)
                  {
                     case 0:
                        _SafeStr_4561.requestCancelTrading();
                        break;
                     case 2:
                        _SafeStr_4561.requestConfirmDeclineTrading();
                  }
                  break;
               case "silver_minus_button":
                  _SafeStr_4561.addSilverFee(false);
                  break;
               case "silver_plus_button":
                  _SafeStr_4561.addSilverFee(true);
            }
         }
      }
      
      private function ownThumbEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         thumbEventProc(param1,param2,true,_SafeStr_4561,_SafeStr_4561.ownUserItems,_SafeStr_4561.ownUserNftItems,_SafeStr_4561.otherUserItems,_SafeStr_4561.otherUserNftItems,_SafeStr_6090,_localization,_soundManager,_waitingSongInfo);
      }
      
      private function othersThumbEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         thumbEventProc(param1,param2,false,_SafeStr_4561,_SafeStr_4561.ownUserItems,_SafeStr_4561.ownUserNftItems,_SafeStr_4561.otherUserItems,_SafeStr_4561.otherUserNftItems,_SafeStr_6090,_localization,_soundManager,_waitingSongInfo);
      }
      
      private function timerEventHandler(param1:TimerEvent) : void
      {
         _windowManager.registerLocalizationParameter("inventory.trading.countdown","counter",String(3 - _SafeStr_4902.currentCount));
         if(_SafeStr_4902.currentCount == 3)
         {
            _SafeStr_4561.confirmCountdownReady();
            _SafeStr_4902.reset();
         }
      }
      
      private function onSongInfoReceivedEvent(param1:SongInfoReceivedEvent) : void
      {
         var _loc8_:Boolean = false;
         var _loc6_:GroupItem = null;
         var _loc7_:* = 0;
         var _loc3_:FurnitureItem = null;
         var _loc4_:String = null;
         var _loc5_:BitmapData = null;
         var _loc2_:_SafeCls_1728 = null;
         if(_waitingSongInfo.length > 0)
         {
            _loc8_ = _waitingSongInfo.pop();
            _loc6_ = _waitingSongInfo.pop();
            _loc7_ = uint(_waitingSongInfo.pop());
            _loc3_ = _loc6_.peek();
            if(_loc3_.extra == param1.id)
            {
               if(_loc8_ && _SafeStr_4561.ownUserItems.getWithIndex(_loc7_) == _loc6_ || !_loc8_ && _SafeStr_4561.otherUserItems.getWithIndex(_loc7_) == _loc6_)
               {
                  _loc4_ = getTraxSongFurniName(_localization,_soundManager,_waitingSongInfo,_loc6_,"",false);
                  _loc5_ = _SafeStr_4561.getInventory().getItemImage(_loc3_);
                  _loc2_ = _loc8_ ? getOwnUsersItemGrid().getGridItemAt(_loc7_) : getOtherUsersItemGrid().getGridItemAt(_loc7_);
                  _SafeStr_6090.updateContent(_loc2_ as _SafeCls_1828,_loc4_,_loc5_);
               }
            }
            else
            {
               _waitingSongInfo.push(_loc7_);
               _waitingSongInfo.push(_loc6_);
               _waitingSongInfo.push(_loc8_);
            }
         }
      }
      
      private function get silverFeeContainer() : _SafeCls_1828
      {
         return _SafeStr_4611.findChildByName("silver_container") as _SafeCls_1828;
      }
      
      private function get yourSilver() : ITextWindow
      {
         return silverFeeContainer.findChildByName("your_silver") as ITextWindow;
      }
      
      private function get otherSilver() : ITextWindow
      {
         return silverFeeContainer.findChildByName("other_silver") as ITextWindow;
      }
      
      private function get silverProgress() : _SafeCls_2117
      {
         return silverFeeContainer.findChildByName("silver_progress_html") as _SafeCls_2117;
      }
      
      private function get feeMinusButton() : IIconButtonWindow
      {
         return silverFeeContainer.findChildByName("silver_minus_button") as IIconButtonWindow;
      }
      
      private function get feePlusButton() : IIconButtonWindow
      {
         return silverFeeContainer.findChildByName("silver_plus_button") as IIconButtonWindow;
      }
      
      private function get silverFeeInfoText() : ITextWindow
      {
         return silverFeeContainer.findChildByName("silver_fee_info_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3581 = "_-qw"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_4561 = "_-52e"
 * @identifier _SafeStr_4611 = "_-r1T"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5107 = "_-M2e"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_6090 = "_-Q2n"
 * @identifier _SafeStr_6096 = "_-V2I"
 */
