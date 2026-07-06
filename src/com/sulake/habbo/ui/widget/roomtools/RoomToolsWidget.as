package com.sulake.habbo.ui.widget.roomtools
{
   import _SafePkg_2008._SafeCls_2172;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.roomevents.events.WiredAchievementsUpdatedEvent;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.RoomToolsWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.chatinput.RoomChatInputWidget;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RoomToolsWidget extends RoomWidgetBase
   {
      
      private static const ROOM_ENTER_INFO_ENABLED_KEY:String = "room.enter.info.enabled";
      
      private static const ROOM_VISIT_HISTORY:RoomVisitHistory = RoomVisitHistory.shared;
      
      private var _currentRoomName:String = "";
      
      private var _SafeStr_4650:RoomToolsToolbarCtrl;
      
      private var _SafeStr_5577:RoomToolsInfoCtrl;
      
      private var _SafeStr_4553:IRoomDesktop;
      
      private var _SafeStr_6726:_SafeCls_70;
      
      private var _SafeStr_5880:Timer;
      
      public function RoomToolsWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:RoomUI)
      {
         super(param1,param2,param3,param4.localization);
         handler.widget = this;
         _SafeStr_4553 = param4.desktop;
         _SafeStr_6726 = param4.freeFlowChat;
         _SafeStr_5577 = new RoomToolsInfoCtrl(this,param2,param3);
         _SafeStr_4650 = new RoomToolsToolbarCtrl(this,param2,param3);
         _SafeStr_4650.updateRoomHistoryButtons();
         _SafeStr_4650.setChatHistoryButton(_SafeStr_6726 != null);
         var _loc5_:String = param4.getProperty("camera.launch.ui.position");
         _SafeStr_4650.setCameraButton(handler.container.sessionDataManager.isPerkAllowed("CAMERA") && (StringUtil.isBlank(_loc5_) || _loc5_ == "room-menu"));
         _SafeStr_4650.setLikeButton(handler.canRate);
         _SafeStr_4650.setAchievementsButton(handler.container.userDefinedRoomEvents.achievementsInRoom.length > 0);
         handler.container.userDefinedRoomEvents.events.addEventListener("WIRED_ACHIEVEMENTS_UPDATED",onAchievementsUpdated);
         _SafeStr_4650.setCollapsed(handler.sessionDataManager.isNoob || !(handler.sessionDataManager.uiFlags & 2));
      }
      
      private function onAchievementsUpdated(param1:WiredAchievementsUpdatedEvent) : void
      {
         _SafeStr_4650.setAchievementsButton(param1.achievements.length > 0);
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5880)
         {
            _SafeStr_5880.stop();
            _SafeStr_5880 = null;
         }
         if(_SafeStr_4650)
         {
            _SafeStr_4650.dispose();
            _SafeStr_4650 = null;
         }
         if(_SafeStr_5577)
         {
            _SafeStr_5577.dispose();
            _SafeStr_5577 = null;
         }
         _SafeStr_6726 = null;
         _SafeStr_4553 = null;
         super.dispose();
      }
      
      public function updateRoomData(param1:_SafeCls_2172) : void
      {
         ROOM_VISIT_HISTORY.updateRoomName(param1.flatId,param1.roomName);
      }
      
      public function storeRoomData(param1:_SafeCls_2172) : void
      {
         ROOM_VISIT_HISTORY.onRoomEntered(param1.flatId,param1.roomName);
         if(_SafeStr_4650)
         {
            _SafeStr_4650.setLikeButton(handler.canRate);
         }
      }
      
      public function showRoomInfo(param1:Boolean, param2:String, param3:String, param4:Array) : void
      {
         if(!_SafeStr_5577)
         {
            return;
         }
         _currentRoomName = param2;
         if(!isRoomEnterInfoEnabled())
         {
            return;
         }
         _SafeStr_5577.showRoomInfo(param1,param2,param3,param4);
      }
      
      public function enterNewRoom(param1:int) : void
      {
         if(!_SafeStr_4650 || !_SafeStr_5577)
         {
            return;
         }
         _SafeStr_4650.disableRoomHistoryButtons();
         if(_SafeStr_5880 != null)
         {
            _SafeStr_5880.stop();
         }
         _SafeStr_5880 = new Timer(2000,1);
         _SafeStr_5880.addEventListener("timer",roomButtonTimerEventHandler);
         _SafeStr_5880.start();
         _SafeStr_5577.setElementVisible("tags",true);
      }
      
      private function roomButtonTimerEventHandler(param1:TimerEvent) : void
      {
         var _loc2_:Timer = param1.target as Timer;
         if(_loc2_)
         {
            _loc2_.stop();
            _loc2_.removeEventListener("timer",roomButtonTimerEventHandler);
         }
         if(_SafeStr_4650)
         {
            _SafeStr_4650.updateRoomHistoryButtons();
         }
      }
      
      public function setCollapsed(param1:Boolean) : void
      {
         if(_SafeStr_4650)
         {
            _SafeStr_4650.setCollapsed(param1);
         }
      }
      
      public function get handler() : RoomToolsWidgetHandler
      {
         return _SafeStr_4574 as RoomToolsWidgetHandler;
      }
      
      public function getIconLocation(param1:String) : _SafeCls_1728
      {
         return _SafeStr_4650.window.findChildByName(param1);
      }
      
      public function getWidgetAreaWidth() : int
      {
         return _SafeStr_4650 ? _SafeStr_4650.right : 0;
      }
      
      public function getChatInputY() : int
      {
         if(!_SafeStr_4553)
         {
            return 0;
         }
         var _loc1_:RoomChatInputWidget = _SafeStr_4553.getWidget("RWE_CHAT_INPUT_WIDGET") as RoomChatInputWidget;
         if(!_loc1_)
         {
            return 0;
         }
         return _loc1_.getChatInputY();
      }
      
      public function getRoomToolbarRight() : int
      {
         return _SafeStr_4650 ? _SafeStr_4650.right : 0;
      }
      
      public function getCurrentRoomZoomText() : String
      {
         var _loc1_:Number = _SafeStr_4553 != null ? _SafeStr_4553.getCurrentRoomCanvasZoomScale() : NaN;
         if(isNaN(_loc1_) || _loc1_ <= 0)
         {
            _loc1_ = 1;
         }
         return (Math.round(Math.log(_loc1_) / 0.6931471805599453) + 1).toString();
      }
      
      public function canZoomRoom(param1:int) : Boolean
      {
         return _SafeStr_4553 != null && _SafeStr_4553.canZoomRoomCanvas(param1);
      }
      
      public function zoomRoom(param1:int) : void
      {
         if(_SafeStr_4553 != null)
         {
            _SafeStr_4553.zoomRoomCanvas(param1);
         }
      }
      
      public function goToNextRoom() : void
      {
         var _loc1_:RoomVisitHistoryEntry = ROOM_VISIT_HISTORY.goForward();
         if(_loc1_ == null)
         {
            return;
         }
         handler.goToPrivateRoom(_loc1_.flatId);
         _SafeStr_4650.disableRoomHistoryButtons();
      }
      
      public function goToPreviousRoom() : void
      {
         var _loc1_:RoomVisitHistoryEntry = ROOM_VISIT_HISTORY.goBack();
         if(_loc1_ == null)
         {
            return;
         }
         handler.goToPrivateRoom(_loc1_.flatId);
         _SafeStr_4650.disableRoomHistoryButtons();
      }
      
      public function get freeFlowChat() : _SafeCls_70
      {
         return _SafeStr_6726;
      }
      
      public function get roomHistory() : RoomVisitHistory
      {
         return ROOM_VISIT_HISTORY;
      }
      
      public function get currentRoomName() : String
      {
         return _currentRoomName;
      }
      
      private function isRoomEnterInfoEnabled() : Boolean
      {
         return handler != null && handler.container != null && handler.container.config != null && handler.container.config.propertyExists("room.enter.info.enabled") && handler.container.config.getBoolean("room.enter.info.enabled");
      }
      
      override public function release() : void
      {
         _SafeStr_4650.release();
         _SafeStr_4650.visible = false;
         _SafeStr_5577.hide();
         _SafeStr_6726.visible = false;
         super.release();
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
         _SafeStr_4553 = param1;
         _SafeStr_4650.visible = true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4553 = "_-Pa"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4650 = "_-Z2v"
 * @identifier _SafeStr_5577 = "_-p4"
 * @identifier _SafeStr_5880 = "_-jL"
 * @identifier _SafeStr_6726 = "_-kM"
 */
