package com.sulake.habbo.ui.widget.chatinput
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.ChatInputWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetChatInputContentUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFloodControlEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetRoomObjectUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserInfoUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetChatMessage;
   import com.sulake.habbo.ui.widget.roomtools.RoomToolsWidget;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class RoomChatInputWidget extends RoomWidgetBase
   {
      
      private static const MIN_PASTE_INTERVAL_MS:int = 0;
      
      private var _visualization:RoomChatInputView;
      
      private var _selectedUserName:String = "";
      
      private var _SafeStr_7446:Boolean = false;
      
      private var _SafeStr_5063:Timer = null;
      
      private var _lastPasteTime:int;
      
      private var _SafeStr_6059:RoomUI;
      
      private var _SafeStr_4553:IRoomDesktop;
      
      public function RoomChatInputWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:RoomUI, param6:IRoomDesktop)
      {
         super(param1,param2,param3,param4);
         _SafeStr_6059 = param5;
         _SafeStr_4553 = param6;
         _visualization = new RoomChatInputView(this);
         (param1 as ChatInputWidgetHandler).widget = this;
      }
      
      public function get floodBlocked() : Boolean
      {
         return _SafeStr_7446;
      }
      
      public function get roomUi() : RoomUI
      {
         return _SafeStr_6059;
      }
      
      public function get handler() : ChatInputWidgetHandler
      {
         return _SafeStr_4574 as ChatInputWidgetHandler;
      }
      
      override public function dispose() : void
      {
         if(_visualization != null)
         {
            _visualization.dispose();
            _visualization = null;
         }
         if(_SafeStr_5063 != null)
         {
            _SafeStr_5063.stop();
            _SafeStr_5063 = null;
         }
         _SafeStr_6059 = null;
         super.dispose();
      }
      
      public function get allowPaste() : Boolean
      {
         return getTimer() - _lastPasteTime > 0;
      }
      
      public function setLastPasteTime() : void
      {
         _lastPasteTime = getTimer();
      }
      
      public function sendChat(param1:String, param2:int, param3:String = "", param4:int = 0) : void
      {
         if(_SafeStr_7446)
         {
            return;
         }
         var _loc5_:RoomWidgetChatMessage = new RoomWidgetChatMessage("RWCM_MESSAGE_CHAT",param1,param2,param3,param4);
         if(messageListener != null)
         {
            messageListener.processWidgetMessage(_loc5_);
         }
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.addEventListener("RWROUE_OBJECT_DESELECTED",onRoomObjectDeselected);
         param1.addEventListener("RWWCIDE_CHAT_INPUT_CONTENT",onChatInputUpdate);
         param1.addEventListener("RWUIUE_PEER",onUserInfo);
         param1.addEventListener("RWFCE_FLOOD_CONTROL",onFloodControl);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWROUE_OBJECT_DESELECTED",onRoomObjectDeselected);
         param1.removeEventListener("RWWCIDE_CHAT_INPUT_CONTENT",onChatInputUpdate);
         param1.removeEventListener("RWUIUE_PEER",onUserInfo);
         param1.removeEventListener("RWFCE_FLOOD_CONTROL",onFloodControl);
      }
      
      private function onRoomObjectDeselected(param1:RoomWidgetRoomObjectUpdateEvent) : void
      {
         _selectedUserName = "";
      }
      
      private function onUserInfo(param1:RoomWidgetUserInfoUpdateEvent) : void
      {
         _selectedUserName = param1.name;
      }
      
      private function onChatInputUpdate(param1:RoomWidgetChatInputContentUpdateEvent) : void
      {
         var _loc2_:String = "";
         switch(param1.messageType)
         {
            case "whisper":
               _loc2_ = localizations.getLocalization("widgets.chatinput.mode.whisper",":tell");
               _visualization.displaySpecialChatMessage(_loc2_,param1.userName);
               break;
            case "shout":
         }
      }
      
      public function refreshChatStyles() : void
      {
         _visualization.createOrUpdateChatStylesView();
      }
      
      private function onReleaseTimerComplete(param1:TimerEvent) : void
      {
         _SafeCls_51.log("Releasing flood blocking");
         _SafeStr_7446 = false;
         if(_visualization != null)
         {
            _visualization.hideFloodBlocking();
         }
         _SafeStr_5063 = null;
      }
      
      private function onReleaseTimerTick(param1:TimerEvent) : void
      {
         if(_visualization != null)
         {
            _visualization.updateBlockText(_SafeStr_5063.repeatCount - _SafeStr_5063.currentCount);
         }
      }
      
      public function checkChatInputPosition() : void
      {
         _visualization.updatePosition(null);
      }
      
      public function getFriendBarWidth() : int
      {
         if(!_SafeStr_6059.friendBarView)
         {
            return 1000;
         }
         return _SafeStr_6059.friendBarView.friendBarWidth;
      }
      
      public function getToolBarWidth() : int
      {
         if(!_SafeStr_6059.toolbar)
         {
            return 1000;
         }
         return _SafeStr_6059.toolbar.toolBarAreaWidth;
      }
      
      public function getRoomToolsWidth() : int
      {
         var _loc1_:RoomToolsWidget = _SafeStr_4553.getWidget("RWE_ROOM_TOOLS") as RoomToolsWidget;
         if(!_loc1_)
         {
            return 0;
         }
         return _loc1_.getWidgetAreaWidth();
      }
      
      public function get selectedUserName() : String
      {
         return _selectedUserName;
      }
      
      public function onFloodControl(param1:RoomWidgetFloodControlEvent) : void
      {
         _SafeStr_7446 = true;
         _SafeCls_51.log("Enabling flood blocking for " + param1.seconds + " seconds");
         if(_SafeStr_5063)
         {
            _SafeStr_5063.reset();
         }
         else
         {
            _SafeStr_5063 = new Timer(1000,param1.seconds);
            _SafeStr_5063.addEventListener("timer",onReleaseTimerTick);
            _SafeStr_5063.addEventListener("timerComplete",onReleaseTimerComplete);
         }
         _SafeStr_5063.start();
         if(_visualization != null)
         {
            _visualization.updateBlockText(param1.seconds);
            _visualization.showFloodBlocking();
         }
      }
      
      override public function get mainWindow() : _SafeCls_1728
      {
         return _visualization.window;
      }
      
      public function hide() : void
      {
         if(mainWindow)
         {
            mainWindow.visible = false;
         }
      }
      
      private function show() : void
      {
         if(mainWindow)
         {
            mainWindow.visible = true;
         }
      }
      
      public function getChatInputY() : int
      {
         return _visualization ? _visualization.getChatInputY() : 0;
      }
      
      public function getChatInputElements() : Array
      {
         var _loc1_:Array = null;
         if(_visualization)
         {
            _loc1_ = _visualization.getChatWindowElements();
         }
         return _loc1_;
      }
      
      public function hideTransientSelectors() : void
      {
         if(_visualization != null)
         {
            _visualization.hideTransientSelectors();
         }
      }
      
      override public function release() : void
      {
         if(_visualization != null)
         {
            _visualization.release();
         }
         hide();
         _SafeStr_4553 = null;
         super.release();
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
         _SafeStr_4553 = param1;
         show();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4553 = "_-Pa"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_5063 = "_-p1H"
 * @identifier _SafeStr_6059 = "_-T12"
 * @identifier _SafeStr_7446 = "_-39"
 */
