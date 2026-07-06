package com.sulake.habbo.ui.widget.roomtools
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.WindowUtils;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetZoomToggleMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.system.System;
   
   public class RoomToolsToolbarCtrl extends RoomToolsCtrlBase implements _SafeCls_64
   {
      
      private static const TOOLBAR_EXPAND_TARGET_X:int = 1;
      
      private static const ANIMATION_DURATION_MS:int = 140;
      
      private static const ROOM_MOUSE_BLOCK_HANDLE_ID:String = "room_tools_toolbar";
      
      private var _SafeStr_4922:RoomToolsHistory;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5118:Boolean = false;
      
      private var _isRegisteredForUpdates:Boolean = false;
      
      private var _SafeStr_7129:Number = 0;
      
      private var _SafeStr_8190:Number = 0;
      
      private var _SafeStr_7841:int = 0;
      
      private var _SafeStr_6965:int = 0;
      
      private var _SafeStr_9622:Boolean = false;
      
      private var _SafeStr_9032:String = "";
      
      private var _SafeStr_9978:Boolean = false;
      
      private var _SafeStr_10169:Boolean = false;
      
      public function RoomToolsToolbarCtrl(param1:RoomToolsWidget, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
         _window = param2.buildFromXML(param3.getAssetByName("room_tools_toolbar_xml").content as XML) as _SafeCls_1828;
         _window.procedure = onWindowEvent;
         _window.addEventListener("WME_OVER",onWindowEvent);
         _window.addEventListener("WME_OUT",onWindowEvent);
         _SafeStr_7129 = getCollapsedExpandedOffsetX();
         updateVisuals();
         ensureUpdateRegistration();
      }
      
      override public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         removeUpdateRegistration();
         removeRoomMouseBlockRect();
         if(_SafeStr_4922)
         {
            _SafeStr_4922.dispose();
            _SafeStr_4922 = null;
         }
         var _loc1_:_SafeCls_1828 = _SafeStr_4549.windowManager.getWindowByName("share_room_link") as _SafeCls_1828;
         if(_loc1_)
         {
            _loc1_.dispose();
         }
         super.dispose();
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function updateRoomHistoryButtons() : void
      {
         if(_SafeStr_4549.roomHistory.canGoForward())
         {
            _window.findChildByName("button_history_forward").enable();
         }
         else
         {
            _window.findChildByName("button_history_forward").disable();
         }
         if(!_SafeStr_4549.roomHistory.canGoBack())
         {
            _window.findChildByName("button_history_back").disable();
         }
         else
         {
            _window.findChildByName("button_history_back").enable();
         }
         if(_SafeStr_4549.roomHistory.length <= 1)
         {
            _window.findChildByName("button_history").disable();
         }
         else
         {
            _window.findChildByName("button_history").enable();
         }
         if(_SafeStr_4922)
         {
            _SafeStr_4922.populate(_SafeStr_4549.roomHistory.getHistoryView());
            updatePosition();
         }
      }
      
      public function disableRoomHistoryButtons() : void
      {
         _window.findChildByName("button_history_forward").disable();
         _window.findChildByName("button_history_back").disable();
      }
      
      private function toggleHistory() : void
      {
         if(_SafeStr_4922)
         {
            _SafeStr_4922.dispose();
            _SafeStr_4922 = null;
         }
         else
         {
            _SafeStr_4922 = new RoomToolsHistory(_windowManager,_assets,handler);
            _SafeStr_4922.populate(_SafeStr_4549.roomHistory.getHistoryView());
            updatePosition();
         }
      }
      
      public function release() : void
      {
         if(_SafeStr_4922)
         {
            toggleHistory();
         }
      }
      
      public function setChatHistoryButton(param1:Boolean) : void
      {
         setElementVisible("button_chat_history",param1);
      }
      
      public function setAchievementsButton(param1:Boolean) : void
      {
         setElementVisible("button_achievements",param1);
      }
      
      public function setCameraButton(param1:Boolean) : void
      {
         setElementVisible("button_camera",param1);
      }
      
      public function setLikeButton(param1:Boolean) : void
      {
         setElementVisible("button_like",param1);
      }
      
      override public function setElementVisible(param1:String, param2:Boolean) : void
      {
         if(!_window)
         {
            return;
         }
         _window.visible = true;
         super.setElementVisible(param1,param2);
         updatePosition();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         _window.visible = param1;
         if(param1)
         {
            updatePosition();
         }
         else
         {
            removeRoomMouseBlockRect();
         }
      }
      
      public function updatePosition() : void
      {
         var _loc1_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:_SafeCls_1728 = null;
         if(!_window)
         {
            return;
         }
         var _loc9_:IItemListWindow = _window.findChildByName("itemlist_buttons") as IItemListWindow;
         var _loc2_:_SafeCls_1728 = _window.findChildByName("window_bg");
         var _loc7_:_SafeCls_1728 = _window.findChildByName("side_bar_collapse");
         var _loc4_:_SafeCls_1728 = _window.findChildByName("side_bar_expand");
         var _loc5_:_SafeCls_1728 = _window.findChildByName("button_collapse");
         var _loc11_:_SafeCls_1728 = _window.findChildByName("button_expand");
         var _loc6_:_SafeCls_1728 = _window.findChildByName("arrow_collapse");
         var _loc10_:_SafeCls_1728 = _window.findChildByName("arrow_expand");
         if(_loc9_ != null && _loc2_ != null && _loc7_ != null && _loc4_ != null)
         {
            _loc1_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _loc9_.numListItems)
            {
               _loc3_ = _loc9_.getListItemAt(_loc8_);
               if(_loc3_.visible)
               {
                  _loc1_ += _loc3_.height;
               }
               _loc8_++;
            }
            _loc7_.height = _loc1_;
            _loc7_.x = 0;
            _loc4_.height = _loc1_;
            _loc4_.x = 0;
            _loc4_.y = 0;
            _window.height = _loc9_.height = _loc2_.height = _loc1_;
            if(_loc5_ != null)
            {
               _loc5_.height = _loc1_;
            }
            if(_loc11_ != null)
            {
               _loc11_.height = _loc1_;
            }
            if(_loc6_ != null)
            {
               _loc6_.y = _loc1_ * 0.5 - _loc6_.height * 0.5;
            }
            if(_loc10_ != null)
            {
               _loc10_.y = _loc1_ * 0.5 - _loc10_.height * 0.5;
            }
         }
         _window.position = new Point(-5,_window.desktop.height - 55 - _window.height);
         if(_SafeStr_4922)
         {
            _SafeStr_4922.window.position = new Point(right - _SafeStr_4922.window.width,_window.position.y - _SafeStr_4922.window.height);
         }
         updateRoomMouseBlockRect();
      }
      
      override public function setCollapsed(param1:Boolean) : void
      {
         if(_SafeStr_4757 == param1 || !_window)
         {
            return;
         }
         _SafeStr_4757 = param1;
         beginAnimation(_SafeStr_4757 ? getCollapsedExpandedOffsetX() : 0);
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:Number = NaN;
         var _loc2_:Number = NaN;
         if(_SafeStr_5118)
         {
            _SafeStr_6965 += param1;
            _loc3_ = Math.min(1,_SafeStr_6965 / 140);
            _loc2_ = 1 - Math.pow(1 - _loc3_,3);
            applyExpandedBranchOffset(_SafeStr_8190 + (_SafeStr_7841 - _SafeStr_8190) * _loc2_);
            updatePosition();
            if(_loc3_ >= 1)
            {
               _SafeStr_5118 = false;
               applyExpandedBranchOffset(_SafeStr_7841);
               updateVisuals();
            }
         }
         updateZoomControls();
      }
      
      private function updateVisuals() : void
      {
         if(!_window || !_window.findChildByName("window_bg"))
         {
            return;
         }
         _window.findChildByName("window_bg").visible = !_SafeStr_4757 || _SafeStr_5118;
         _window.findChildByName("side_bar_collapse").visible = !_SafeStr_4757;
         _window.findChildByName("side_bar_expand").visible = _SafeStr_4757;
         applyExpandedBranchOffset(_SafeStr_7129);
         updatePosition();
         updateZoomControls();
      }
      
      private function beginAnimation(param1:int) : void
      {
         _SafeStr_8190 = _SafeStr_7129;
         _SafeStr_7841 = param1;
         _SafeStr_6965 = 0;
         _SafeStr_5118 = _SafeStr_8190 != _SafeStr_7841;
         updateVisuals();
         if(!_SafeStr_5118)
         {
            return;
         }
         ensureUpdateRegistration();
         if(!_isRegisteredForUpdates)
         {
            _SafeStr_5118 = false;
            applyExpandedBranchOffset(param1);
            updateVisuals();
         }
      }
      
      private function ensureUpdateRegistration() : void
      {
         var _loc1_:_SafeCls_50 = getUpdateComponent();
         if(!_isRegisteredForUpdates && _loc1_ != null)
         {
            _loc1_.registerUpdateReceiver(this,1);
            _isRegisteredForUpdates = true;
         }
      }
      
      private function removeUpdateRegistration() : void
      {
         var _loc1_:_SafeCls_50 = getUpdateComponent();
         if(_isRegisteredForUpdates && _loc1_ != null)
         {
            _loc1_.removeUpdateReceiver(this);
         }
         _isRegisteredForUpdates = false;
      }
      
      private function updateZoomControls() : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:ITextWindow = _window.findChildByName("zoom_text") as ITextWindow;
         var _loc1_:Boolean = _SafeStr_4549.canZoomRoom(1);
         var _loc3_:Boolean = _SafeStr_4549.canZoomRoom(-1);
         var _loc6_:String = _SafeStr_4549.getCurrentRoomZoomText();
         if(_SafeStr_9622 && _loc6_ == _SafeStr_9032 && _loc1_ == _SafeStr_9978 && _loc3_ == _SafeStr_10169)
         {
            return;
         }
         if(_loc2_ != null)
         {
            _loc2_.caption = _SafeStr_4549.localizations.registerParameter("room.zoom.text","zoom_level",_loc6_);
         }
         var _loc5_:_SafeCls_1728 = _window.findChildByName("zoom_in_btn");
         if(_loc5_ != null)
         {
            WindowUtils.disableSection(_loc5_,!_loc1_);
         }
         var _loc4_:_SafeCls_1728 = _window.findChildByName("zoom_out_btn");
         if(_loc4_ != null)
         {
            WindowUtils.disableSection(_loc4_,!_loc3_);
         }
         _SafeStr_9622 = true;
         _SafeStr_9032 = _loc6_;
         _SafeStr_9978 = _loc1_;
         _SafeStr_10169 = _loc3_;
      }
      
      private function applyExpandedBranchOffset(param1:Number) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _window.findChildByName("window_bg");
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_7129 = param1;
         _loc2_.x = 1 + param1;
      }
      
      private function getCollapsedExpandedOffsetX() : int
      {
         if(!_window)
         {
            return 0;
         }
         var _loc1_:_SafeCls_1728 = _window.findChildByName("window_bg");
         var _loc2_:_SafeCls_1728 = _window.findChildByName("side_bar_expand");
         if(_loc1_ == null || _loc2_ == null)
         {
            return 0;
         }
         return _loc2_.width - _loc1_.width - 1;
      }
      
      private function getUpdateComponent() : _SafeCls_50
      {
         return handler && handler.container ? handler.container.roomEngine as _SafeCls_50 : null;
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var message:RoomWidgetZoomToggleMessage;
         var link:String;
         var window:_SafeCls_1828;
         var asset:XML;
         var openCameraEvent:HabboToolbarEvent;
         var event:_SafeCls_1884 = param1;
         var target:_SafeCls_1728 = param2;
         if(event.type == "WE_PARENT_RESIZED" && _window && _window.parent && event.target == _window.parent)
         {
            return updatePosition();
         }
         var _loc6_:String = event.type;
         if("WME_CLICK" === _loc6_)
         {
            clearCollapseTimer();
            switch(target.name)
            {
               case "button_settings":
                  handler.toggleRoomInfoWindow();
                  break;
               case "zoom_in_btn":
                  _SafeStr_4549.zoomRoom(1);
                  updateZoomControls();
                  break;
               case "zoom_out_btn":
                  _SafeStr_4549.zoomRoom(-1);
                  updateZoomControls();
                  break;
               case "button_zoom":
                  if(_SafeStr_4549.messageListener)
                  {
                     message = new RoomWidgetZoomToggleMessage();
                     _SafeStr_4549.messageListener.processWidgetMessage(message);
                  }
                  break;
               case "button_collapse":
               case "button_expand":
                  _SafeStr_4549.setCollapsed(!_SafeStr_4757);
                  handler.sessionDataManager.setRoomToolsState(!_SafeStr_4757);
                  break;
               case "button_history_back":
                  _SafeStr_4549.goToPreviousRoom();
                  break;
               case "button_history_forward":
                  _SafeStr_4549.goToNextRoom();
                  break;
               case "button_history":
                  toggleHistory();
                  break;
               case "button_chat_history":
                  if(_SafeStr_4549.freeFlowChat)
                  {
                     _SafeStr_4549.freeFlowChat.toggleVisibility();
                  }
                  break;
               case "button_achievements":
                  (_SafeStr_4549.handler.container.roomEngine as _SafeCls_50).context.createLinkEvent("questengine/achievements/wired_games");
                  break;
               case "button_like":
                  handler.rateRoom();
                  _window.findChildByName("button_like").disable();
                  break;
               case "button_share":
                  link = getEmbedData();
                  window = _SafeStr_4549.windowManager.getWindowByName("share_room_link") as _SafeCls_1828;
                  if(window)
                  {
                     window.dispose();
                     break;
                  }
                  if(window == null)
                  {
                     asset = _assets.getAssetByName("share_room_xml").content as XML;
                     if(asset)
                     {
                        window = _SafeStr_4549.windowManager.buildFromXML(asset) as _SafeCls_1828;
                     }
                  }
                  if(window)
                  {
                     HabboTracking.getInstance().trackEventLog("RoomLink","click","client.room_link.clicked");
                     window.name = "share_room_link";
                     window.center();
                     window.findChildByTag("close").addEventListener("WME_CLICK",function(param1:WindowMouseEvent, param2:_SafeCls_1728 = null):void
                     {
                        window.dispose();
                     });
                     window.findChildByName("embed_src_txt").caption = getEmbedData();
                     window.findChildByName("embed_src_direct_txt").caption = getEmbedData("embed_src_direct_txt","${url.prefix}/room/%roomId%");
                     IStaticBitmapWrapperWindow(window.findChildByName("thumbnail_image")).assetUri = getThumbnailUrl();
                  }
                  try
                  {
                     System.setClipboard(getEmbedData());
                     break;
                  }
                  catch(error:Error)
                  {
                     break;
                  }
                  break;
               case "button_camera":
                  openCameraEvent = new HabboToolbarEvent("HTE_ICON_CAMERA");
                  openCameraEvent.iconName = "roomToolsMenu";
                  handler.container.toolbar.events.dispatchEvent(openCameraEvent);
            }
         }
      }
      
      private function getEmbedData(param1:String = "navigator.embed.src", param2:String = "") : String
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         if(_SafeStr_4549.handler.navigator.enteredGuestRoomData != null)
         {
            _loc4_ = "private";
            _loc5_ = "" + _SafeStr_4549.handler.navigator.enteredGuestRoomData.flatId;
         }
         var _loc3_:String = _SafeStr_4549.handler.container.config.getProperty("user.hash");
         if(_SafeStr_4549.localizations.hasLocalization(param1))
         {
            _SafeStr_4549.localizations.registerParameter(param1,"roomType",_loc4_);
            _SafeStr_4549.localizations.registerParameter(param1,"embedCode",_loc3_);
            _SafeStr_4549.localizations.registerParameter(param1,"roomId",_loc5_);
         }
         else if(param2 != "")
         {
            param2 = param2.replace("${url.prefix}",_SafeStr_4549.handler.container.config.getProperty("url.prefix"));
            return param2.replace("%roomId%",_loc5_);
         }
         return _SafeStr_4549.localizations.getLocalization(param1,param2);
      }
      
      private function getThumbnailUrl() : String
      {
         var _loc1_:String = null;
         if(_SafeStr_4549.handler.navigator.enteredGuestRoomData == null)
         {
            return null;
         }
         var _loc2_:String = "";
         if(_SafeStr_4549.handler.navigator.enteredGuestRoomData.officialRoomPicRef != null)
         {
            if(_SafeStr_4549.handler.container.config.getBoolean("new.navigator.official.room.thumbnails.in.amazon"))
            {
               _loc1_ = _SafeStr_4549.handler.container.config.getProperty("navigator.thumbnail.url_base");
               _loc2_ = _loc1_ + _SafeStr_4549.handler.navigator.enteredGuestRoomData.flatId + ".png";
            }
            else
            {
               _loc2_ = _SafeStr_4549.handler.container.config.getProperty("image.library.url") + _SafeStr_4549.handler.navigator.enteredGuestRoomData.officialRoomPicRef;
            }
         }
         else
         {
            _loc1_ = _SafeStr_4549.handler.container.config.getProperty("navigator.thumbnail.url_base");
            _loc2_ = _loc1_ + _SafeStr_4549.handler.navigator.enteredGuestRoomData.flatId + ".png";
         }
         return _loc2_;
      }
      
      public function get right() : int
      {
         var _loc2_:_SafeCls_1728 = null;
         _loc2_ = null;
         if(!_window)
         {
            return 0;
         }
         if(_SafeStr_4757 && !_SafeStr_5118)
         {
            _loc2_ = _window.findChildByName("side_bar_expand");
            return _loc2_ ? _loc2_.width + -5 : 0;
         }
         var _loc4_:int = 0;
         var _loc1_:_SafeCls_1728 = _window.findChildByName("window_bg");
         _loc2_ = _window.findChildByName("side_bar_expand");
         var _loc3_:_SafeCls_1728 = _window.findChildByName("side_bar_collapse");
         if(_loc1_ != null && _loc1_.visible)
         {
            _loc4_ = Math.max(_loc4_,Math.round(_loc1_.x + _loc1_.width));
         }
         if(_loc2_ != null && _loc2_.visible)
         {
            _loc4_ = Math.max(_loc4_,Math.round(_loc2_.x + _loc2_.width));
         }
         if(_loc3_ != null && _loc3_.visible)
         {
            _loc4_ = Math.max(_loc4_,Math.round(_loc3_.x + _loc3_.width));
         }
         return _loc4_ + -5;
      }
      
      private function updateRoomMouseBlockRect() : void
      {
         if(_window == null || !_window.visible || handler == null || handler.container == null || handler.container.roomEngine == null)
         {
            removeRoomMouseBlockRect();
            return;
         }
         var _loc1_:_SafeCls_1728 = _window.findChildByName("window_bg");
         if(_loc1_ == null || !_loc1_.visible || _loc1_.width <= 0 || _loc1_.height <= 0)
         {
            removeRoomMouseBlockRect();
            return;
         }
         var _loc2_:Rectangle = new Rectangle();
         _loc1_.getGlobalRectangle(_loc2_);
         if(_loc2_.isEmpty())
         {
            removeRoomMouseBlockRect();
            return;
         }
         handler.container.roomEngine.setMouseEventsDisabledRect("room_tools_toolbar",_loc2_);
      }
      
      private function removeRoomMouseBlockRect() : void
      {
         if(handler != null && handler.container != null && handler.container.roomEngine != null)
         {
            handler.container.roomEngine.removeMouseEventsDisabledRect("room_tools_toolbar");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4757 = "_-Oe"
 * @identifier _SafeStr_4922 = "_-N1D"
 * @identifier _SafeStr_5118 = "_-C2S"
 * @identifier _SafeStr_6965 = "_-ue"
 * @identifier _SafeStr_7129 = "_-VX"
 * @identifier _SafeStr_7841 = "_-N24"
 * @identifier _SafeStr_8190 = "_-a6"
 * @identifier _SafeStr_9032 = "_-9y"
 * @identifier _SafeStr_9622 = "_-m13"
 * @identifier _SafeStr_9978 = "_-C1D"
 * @identifier _SafeStr_10169 = "_-A2B"
 */
