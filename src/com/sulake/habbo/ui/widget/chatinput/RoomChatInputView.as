package com.sulake.habbo.ui.widget.chatinput
{
   import _SafePkg_1920._SafeCls_3291;
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3789;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.habbicons._SafeCls_1815;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.freeflowchat.style._SafeCls_1775;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.inventory.events.HabboUnseenItemsUpdatedEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.ui.widget.chatinput.habbiconselector.HabbiconSelector;
   import com.sulake.habbo.ui.widget.chatinput.styleselector.ChatStyleSelector;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetChatTypingMessage;
   import com.sulake.habbo.utils._SafeCls_2916;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.InteractiveObject;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import flash.utils.Timer;
   
   public class RoomChatInputView
   {
      
      private static const MARGIN_H:int = 12;
      
      private static const TOOLBAR_EXTRA_H:int = 100;
      
      private static const CHAT_HELP_INTERNAL_CLIENT_LINK:String = "habbopages/chat/commands";
      
      private static const _SafeStr_11379:String = "habbicons/open";
      
      private var _SafeStr_4549:RoomChatInputWidget;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4562:ITextFieldWindow;
      
      private var _SafeStr_8775:_SafeCls_1728;
      
      private var _SafeStr_6931:_SafeCls_1728;
      
      private var _SafeStr_5026:_SafeCls_3789;
      
      private var _SafeStr_5958:IRegionWindow;
      
      private var _SafeStr_7138:Boolean = false;
      
      private var _SafeStr_4632:_SafeCls_1828;
      
      private var _SafeStr_8219:_SafeCls_1828;
      
      private var _SafeStr_7469:_SafeCls_1828;
      
      private var _SafeStr_5167:_SafeCls_1728;
      
      private var _SafeStr_5065:_SafeCls_2133;
      
      private var _SafeStr_6589:BitmapData;
      
      private var _SafeStr_8332:int;
      
      private var _SafeStr_5559:_SafeCls_1815;
      
      private var _SafeStr_7376:Boolean;
      
      private var _SafeStr_5058:_SafeCls_1828;
      
      private var _chatModeIdShout:String;
      
      private var _SafeStr_7282:String;
      
      private var _SafeStr_10159:String;
      
      private var _SafeStr_7513:Boolean = false;
      
      private var _SafeStr_9680:TextFormat;
      
      private var _SafeStr_5131:Boolean = false;
      
      private var _SafeStr_6063:Boolean = false;
      
      private var _SafeStr_5034:Timer;
      
      private var _SafeStr_5177:Timer;
      
      private var _SafeStr_4911:Timer;
      
      private var _SafeStr_4978:String = "";
      
      private var _SafeStr_5272:Timer;
      
      private var _SafeStr_8587:Boolean = false;
      
      private var _SafeStr_5060:Timer;
      
      private var _SafeStr_8306:int = 0;
      
      private var _SafeStr_5655:Timer;
      
      private var _SafeStr_4774:ChatStyleSelector;
      
      private var _SafeStr_4753:HabbiconSelector;
      
      public function RoomChatInputView(param1:RoomChatInputWidget)
      {
         var _loc3_:_SafeCls_49 = null;
         var _loc2_:int = 0;
         super();
         _SafeStr_4549 = param1;
         _SafeStr_7282 = param1.localizations.getLocalization("widgets.chatinput.mode.whisper",":tell");
         _chatModeIdShout = param1.localizations.getLocalization("widgets.chatinput.mode.shout",":shout");
         _SafeStr_10159 = param1.localizations.getLocalization("widgets.chatinput.mode.speak",":speak");
         _SafeStr_5034 = new Timer(1000,1);
         _SafeStr_5034.addEventListener("timerComplete",onTypingTimerComplete);
         _SafeStr_5177 = new Timer(10000,1);
         _SafeStr_5177.addEventListener("timerComplete",onIdleTimerComplete);
         _SafeStr_8587 = sessionDataManager.isNoob || sessionDataManager.isRealNoob;
         if(_SafeStr_8587)
         {
            _loc3_ = param1.handler.container.config;
            if(_loc3_.getProperty("nux.chat.reminder.shown") != "1")
            {
               _loc2_ = _loc3_.getInteger("nux.noob.chat.reminder.delay",240);
               _SafeStr_4911 = new Timer(_loc2_ * 1000,1);
               _SafeStr_4911.addEventListener("timerComplete",onNuxIdleTimerComplete);
               _SafeStr_4911.start();
            }
         }
         _SafeStr_9680 = new TextFormat(null,null,10066329,null,true,false);
         createWindow();
      }
      
      private static function isWindowInTree(param1:_SafeCls_1728, param2:_SafeCls_1728) : Boolean
      {
         while(param1 != null)
         {
            if(param1 == param2)
            {
               return true;
            }
            param1 = param1.parent;
         }
         return false;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_8587)
         {
            widget.windowManager.hideHint();
            widget.windowManager.unregisterHintWindow("nux_chat_reminder");
         }
         if(_SafeStr_4549 && _SafeStr_4549.roomUi && _SafeStr_4549.roomUi.inventory && _SafeStr_4549.roomUi.inventory.events)
         {
            _SafeStr_4549.roomUi.inventory.events.removeEventListener("HUIUE_UNSEEN_ITEMS_CHANGED",onUnseenItemsUpdated);
         }
         unregisterHabbiconButtonListeners();
         unregisterHabbiconAssetsListener();
         clearHabbiconButtonSetIcon();
         _SafeStr_4549 = null;
         if(_SafeStr_4562)
         {
            _SafeStr_4562.removeEventListener("WME_DOWN",windowMouseEventProcessor);
            _SafeStr_4562.removeEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
            _SafeStr_4562.removeEventListener("WKE_KEY_UP",keyUpHandler);
            _SafeStr_4562.removeEventListener("WE_CHANGE",onInputChanged);
            _SafeStr_4562.removeEventListener("WME_OVER",onInputHoverRegionMouseEvent);
            _SafeStr_4562.removeEventListener("WME_OUT",onInputHoverRegionMouseEvent);
            _SafeStr_4562 = null;
         }
         _SafeStr_8775 = null;
         _SafeStr_6931 = null;
         if(_SafeStr_5026)
         {
            _SafeStr_5026.removeEventListener("WME_CLICK",onHelpButtonMouseEvent);
            _SafeStr_5026.removeEventListener("WME_OVER",onHelpButtonMouseEvent);
            _SafeStr_5026.removeEventListener("WME_OUT",onHelpButtonMouseEvent);
            _SafeStr_5026 = null;
         }
         if(_SafeStr_5958)
         {
            _SafeStr_5958.removeEventListener("WME_OVER",onInputHoverRegionMouseEvent);
            _SafeStr_5958.removeEventListener("WME_OUT",onInputHoverRegionMouseEvent);
            _SafeStr_5958 = null;
         }
         if(_SafeStr_5167)
         {
            _SafeStr_5167.removeEventListener("WME_CLICK",onHabbiconButtonMouseEvent);
            _SafeStr_5167 = null;
         }
         _SafeStr_5065 = null;
         _SafeStr_5058 = null;
         if(_SafeStr_4753)
         {
            _SafeStr_4753.dispose();
            _SafeStr_4753 = null;
         }
         if(_SafeStr_4632 != null)
         {
            _SafeStr_4632.dispose();
            _SafeStr_4632 = null;
         }
         if(_SafeStr_4774 != null)
         {
            _SafeStr_4774.dispose();
            _SafeStr_4774 = null;
         }
         if(_SafeStr_5034 != null)
         {
            _SafeStr_5034.reset();
            _SafeStr_5034.removeEventListener("timerComplete",onTypingTimerComplete);
            _SafeStr_5034 = null;
         }
         if(_SafeStr_5177 != null)
         {
            _SafeStr_5177.reset();
            _SafeStr_5177.removeEventListener("timerComplete",onIdleTimerComplete);
            _SafeStr_5177 = null;
         }
         if(_SafeStr_4911 != null)
         {
            _SafeStr_4911.reset();
            _SafeStr_4911.removeEventListener("timerComplete",onNuxIdleTimerComplete);
            _SafeStr_4911 = null;
         }
         if(_SafeStr_5060 != null)
         {
            _SafeStr_5060.reset();
            _SafeStr_5060.removeEventListener("timerComplete",onChatReminderTimer);
            _SafeStr_5060 = null;
         }
         if(_SafeStr_5272)
         {
            _SafeStr_5272.reset();
            _SafeStr_5272.removeEventListener("timerComplete",onRemoveDimmer);
            _SafeStr_5272 = null;
         }
         if(_window)
         {
            _window.procedure = null;
         }
         if(_window && _window.desktop)
         {
            _window.desktop.removeChild(_window);
         }
      }
      
      public function release() : void
      {
         if(_SafeStr_5034 != null)
         {
            _SafeStr_5034.reset();
         }
         if(_SafeStr_5177 != null)
         {
            _SafeStr_5177.reset();
         }
         _SafeStr_5131 = false;
         _SafeStr_6063 = false;
         stopHelpButtonHideTimer();
      }
      
      private function createWindow() : void
      {
         if(_SafeStr_4632 != null)
         {
            return;
         }
         var _loc1_:XmlAsset = _SafeStr_4549.assets.getAssetByName("chatinput_window_new") as XmlAsset;
         if(_loc1_ == null || _loc1_.content == null)
         {
            return;
         }
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc1_.content as XML) as _SafeCls_1828;
         _window.width = _window.desktop.width;
         _window.height = _window.desktop.height;
         _window.invalidate();
         _window.procedure = chatInputWindowProcedure;
         _SafeStr_8219 = _SafeCls_1828(_window.findChildByName("chatstyles_menu"));
         _SafeStr_7469 = _SafeCls_1828(_window.findChildByName("habbicon_menu"));
         _SafeStr_4632 = _window.findChildByName("bubblecont") as _SafeCls_1828;
         _SafeStr_4632.tags.push("room_widget_chatinput");
         _SafeStr_4562 = _SafeStr_4632.findChildByName("chat_input") as ITextFieldWindow;
         _SafeStr_8775 = _SafeStr_4632.findChildByName("input_border");
         _SafeStr_5167 = _SafeStr_4632.findChildByName("chat_extra_button");
         _SafeStr_5065 = _SafeStr_4632.findChildByName("chat_extra_set_icon") as _SafeCls_2133;
         if(_SafeStr_5065)
         {
            _SafeStr_5065.visible = false;
         }
         if(_SafeStr_5167)
         {
            _SafeStr_5167.visible = habbiconsEnabled();
            _SafeStr_5167.addEventListener("WME_CLICK",onHabbiconButtonMouseEvent);
         }
         if(_SafeStr_4549.roomUi && _SafeStr_4549.roomUi.inventory && _SafeStr_4549.roomUi.inventory.events)
         {
            _SafeStr_4549.roomUi.inventory.events.addEventListener("HUIUE_UNSEEN_ITEMS_CHANGED",onUnseenItemsUpdated);
         }
         _SafeStr_6931 = _SafeStr_4632.findChildByName("block_text");
         _SafeStr_5958 = IRegionWindow(_SafeStr_4632.findChildByName("helpbutton_show_hover_region"));
         _SafeStr_5958.addEventListener("WME_OVER",onInputHoverRegionMouseEvent);
         _SafeStr_5958.addEventListener("WME_OUT",onInputHoverRegionMouseEvent);
         updatePosition();
         _SafeStr_4562.setParamFlag(1,true);
         _SafeStr_4562.addEventListener("WME_DOWN",windowMouseEventProcessor);
         _SafeStr_4562.addEventListener("WKE_KEY_DOWN",windowKeyEventProcessor);
         _SafeStr_4562.addEventListener("WKE_KEY_UP",keyUpHandler);
         _SafeStr_4562.addEventListener("WE_CHANGE",onInputChanged);
         _SafeStr_4562.addEventListener("WME_OVER",onInputHoverRegionMouseEvent);
         _SafeStr_4562.addEventListener("WME_OUT",onInputHoverRegionMouseEvent);
         _SafeStr_4562.toolTipDelay = 0;
         _SafeStr_4562.toolTipIsDynamic = true;
         _SafeStr_7513 = true;
         _SafeStr_4562.setTextFormat(_SafeStr_9680);
         _SafeStr_4978 = "";
         _window.addEventListener("WE_PARENT_RESIZED",updatePosition);
         _window.addEventListener("WE_PARENT_ADDED",updatePosition);
         createOrUpdateChatStylesView();
         createOrUpdateHabbiconSelector();
         updateHabbiconUnseenCounter();
         createAndAttachDimmerWindow();
         _SafeStr_5026 = _SafeCls_3789(_window.findChildByName("helpbutton"));
         _SafeStr_5026.addEventListener("WME_CLICK",onHelpButtonMouseEvent);
         _SafeStr_5026.addEventListener("WME_OVER",onHelpButtonMouseEvent);
         _SafeStr_5026.addEventListener("WME_OUT",onHelpButtonMouseEvent);
         _SafeStr_5026.visible = false;
      }
      
      public function createOrUpdateChatStylesView() : void
      {
         var _loc5_:ISessionDataManager = null;
         var _loc6_:_SafeCls_70 = null;
         var _loc1_:Array = null;
         var _loc2_:Array = null;
         var _loc3_:Boolean = false;
         var _loc7_:_SafeCls_1775 = null;
         if(customChatStylesEnabled() && !_SafeStr_4549.handler.container.roomSession.isGameSession && _SafeStr_4549.handler.container.freeFlowChat != null && _SafeStr_4549.handler.container.freeFlowChat.chatStyleLibrary != null)
         {
            _loc5_ = _SafeStr_4549.handler.container.sessionDataManager;
            _loc6_ = _SafeStr_4549.handler.container.freeFlowChat;
            _loc1_ = [];
            _loc2_ = _SafeStr_4549.roomUi.getProperty("disabled.custom.chat.styles").split(",");
            _loc3_ = _loc5_.hasSecurity(4);
            for each(var _loc4_ in _loc6_.chatStyleLibrary.getStyleIds())
            {
               _loc7_ = _loc6_.chatStyleLibrary.getStyle(_loc4_);
               if(!_loc7_.isSystemStyle)
               {
                  if(isNftChatStyle(_loc4_))
                  {
                     if(_loc5_.hasNftChatStyle(_loc4_))
                     {
                        _loc1_.push(_loc4_);
                     }
                  }
                  else
                  {
                     if(isStaticStyle(_loc4_) && !_loc7_.purchasable)
                     {
                        if(_loc7_.isStaffOverrideable && _loc3_)
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                        if(_loc7_.isAmbassadorOnly && (_loc3_ || _loc5_.isAmbassador))
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                        if(_loc2_.indexOf(_loc4_.toString()) != -1)
                        {
                           continue;
                        }
                        if(_loc7_.isHcOnly && _loc5_.hasClub)
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                        if(!_loc7_.isHcOnly && !_loc7_.isAmbassadorOnly)
                        {
                           _loc1_.push(_loc4_);
                           continue;
                        }
                     }
                     if(_loc5_.hasPurchasableChatStyle(_loc4_))
                     {
                        _loc1_.push(_loc4_);
                     }
                  }
               }
            }
            createChatStyleSelectorMenuItems(_loc1_);
         }
         else if(_SafeStr_4632.findChildByName("chat_input_container") is IItemListWindow)
         {
            IItemListWindow(_SafeStr_4632.findChildByName("chat_input_container")).removeListItemAt(0);
         }
      }
      
      private function isNftChatStyle(param1:int) : Boolean
      {
         return param1 >= 1000 && param1 <= 9999;
      }
      
      private function isPurchasableStyle(param1:int) : Boolean
      {
         return param1 >= 10000 && param1 <= 99999;
      }
      
      private function isStaticStyle(param1:int) : Boolean
      {
         return param1 < 1000;
      }
      
      private function customChatStylesEnabled() : Boolean
      {
         return _SafeStr_4549.roomUi.getBoolean("custom.chat.styles.enabled");
      }
      
      private function createAndAttachDimmerWindow() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         if(RoomEnterEffect.isRunning())
         {
            _loc1_ = _SafeStr_4549.windowManager.createWindow("chat_dimmer","",30,1,0x80 | 0x0800 | 1,new Rectangle(0,0,_SafeStr_4632.width,_SafeStr_4632.height),null,0);
            _loc1_.color = 0;
            _loc1_.blend = 0.3;
            _SafeStr_4632.addChild(_loc1_);
            _SafeStr_4632.invalidate();
            if(_SafeStr_5272 == null)
            {
               _SafeStr_5272 = new Timer(RoomEnterEffect.totalRunningTime,1);
               _SafeStr_5272.addEventListener("timerComplete",onRemoveDimmer);
               _SafeStr_5272.start();
            }
         }
      }
      
      private function onRemoveDimmer(param1:TimerEvent) : void
      {
         _SafeStr_5272.removeEventListener("timerComplete",onRemoveDimmer);
         _SafeStr_5272 = null;
         var _loc2_:_SafeCls_1728 = _SafeStr_4632.findChildByName("chat_dimmer");
         if(_loc2_ != null)
         {
            _SafeStr_4632.removeChild(_loc2_);
            _SafeStr_4549.windowManager.destroy(_loc2_);
         }
      }
      
      public function updatePosition(param1:_SafeCls_1884 = null, param2:int = 10000, param3:int = 10000) : void
      {
         _window.width = _window.desktop.width;
         _window.height = _window.desktop.height;
         var _loc11_:Point = new Point();
         if(!_SafeStr_4632)
         {
            return;
         }
         var _loc6_:int = widget.getToolBarWidth();
         var _loc8_:int = widget.getFriendBarWidth();
         var _loc7_:int = _window.desktop.width / 2 - _SafeStr_4632.width / 2;
         var _loc9_:int = 0;
         var _loc10_:int = _SafeStr_4632.width + 12;
         var _loc5_:Boolean = _window.desktop.width - _loc6_ - _loc8_ > _loc10_;
         var _loc4_:Boolean = _loc5_ && _loc7_ >= _loc6_ + 12 + 100 && _loc7_ + _SafeStr_4632.width <= _window.desktop.width - _loc8_;
         if(_loc4_)
         {
            _loc9_ = _loc7_;
            _SafeStr_4632.y = _window.desktop.height - 104;
         }
         else
         {
            _loc9_ = widget.getRoomToolsWidth() + 12;
            _SafeStr_4632.y = _window.desktop.height - 160;
         }
         _SafeStr_4632.x = Math.max(_loc7_,_loc9_);
         if(_SafeStr_4774)
         {
            _SafeStr_4774.alignMenuToSelector();
         }
         if(_SafeStr_4753)
         {
            _SafeStr_4753.alignToAnchor();
         }
      }
      
      private function onSend(param1:WindowMouseEvent) : void
      {
         if(!_SafeStr_7513)
         {
            sendChatFromInputField();
         }
      }
      
      public function hideFloodBlocking() : void
      {
         _SafeStr_4562.visible = true;
         _SafeStr_6931.visible = false;
      }
      
      public function showFloodBlocking() : void
      {
         _SafeStr_4562.visible = false;
         _SafeStr_6931.visible = true;
      }
      
      public function updateBlockText(param1:int) : void
      {
         _SafeStr_6931.caption = _SafeStr_4549.localizations.registerParameter("chat.input.alert.flood","time",param1.toString());
      }
      
      public function displaySpecialChatMessage(param1:String, param2:String = "") : void
      {
         if(_SafeStr_4632 == null || _SafeStr_4562 == null)
         {
            return;
         }
         _SafeStr_4562.enable();
         _SafeStr_4562.selectable = true;
         _SafeStr_4562.text = "";
         setInputFieldFocus();
         _SafeStr_4562.text += param1 + " ";
         if(param2.length > 0)
         {
            _SafeStr_4562.text += param2 + " ";
         }
         _SafeStr_4562.setSelection(_SafeStr_4562.text.length,_SafeStr_4562.text.length);
         _SafeStr_4978 = _SafeStr_4562.text;
      }
      
      private function windowMouseEventProcessor(param1:_SafeCls_1884 = null, param2:_SafeCls_1728 = null) : void
      {
         setInputFieldFocus();
      }
      
      private function chatInputWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            hideSelectorsIfClickOutside(param2);
         }
         else if(param1.type == "WME_CLICK_AWAY")
         {
            hideSelectorsIfClickOutside(param1.related);
         }
      }
      
      private function hideSelectorsIfClickOutside(param1:_SafeCls_1728) : void
      {
         if(_SafeStr_4753 != null && _SafeStr_4753.visible && !isWindowInTree(param1,_SafeStr_5167) && !_SafeStr_4753.containsWindow(param1))
         {
            _SafeStr_4753.hide();
            updateHabbiconUnseenCounter();
         }
         if(_SafeStr_4774 != null && _SafeStr_4774.visible && !_SafeStr_4774.containsWindow(param1))
         {
            _SafeStr_4774.hide();
         }
      }
      
      private function windowKeyEventProcessor(param1:_SafeCls_1884 = null, param2:_SafeCls_1728 = null) : void
      {
         var _loc7_:* = 0;
         var _loc3_:Boolean = false;
         var _loc6_:WindowKeyboardEvent = null;
         var _loc4_:KeyboardEvent = null;
         var _loc8_:String = null;
         var _loc5_:Array = null;
         if(_SafeStr_4632 == null || _SafeStr_4549 == null || _SafeStr_4549.floodBlocked)
         {
            return;
         }
         if(anotherFieldHasFocus())
         {
            return;
         }
         setInputFieldFocus();
         if(param1 is WindowKeyboardEvent)
         {
            _loc6_ = param1 as WindowKeyboardEvent;
            _loc7_ = _loc6_.charCode;
            _loc3_ = _loc6_.shiftKey;
         }
         if(param1 is KeyboardEvent)
         {
            _loc4_ = param1 as KeyboardEvent;
            _loc7_ = _loc4_.charCode;
            _loc3_ = _loc4_.shiftKey;
         }
         if(_loc4_ == null && _loc6_ == null)
         {
            return;
         }
         if(_loc7_ == 32)
         {
            checkSpecialKeywordForInput();
         }
         if(_loc7_ == 13)
         {
            sendChatFromInputField(_loc3_);
            setButtonPressedState(true);
         }
         if(_loc7_ == 8)
         {
            if(_SafeStr_4562 != null)
            {
               _loc8_ = _SafeStr_4562.text;
               _loc5_ = _loc8_.split(" ");
               if(_loc5_[0] == _SafeStr_7282 && _loc5_.length == 3 && _loc5_[2] == "")
               {
                  _SafeStr_4562.text = "";
                  _SafeStr_4978 = "";
               }
            }
         }
      }
      
      private function keyUpHandler(param1:WindowKeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            setButtonPressedState(false);
         }
      }
      
      private function setButtonPressedState(param1:Boolean) : void
      {
      }
      
      private function onInputChanged(param1:_SafeCls_1884) : void
      {
         var _loc2_:ITextFieldWindow = param1.window as ITextFieldWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_5177.reset();
         var _loc3_:Boolean = _loc2_.text.length == 0;
         if(_loc3_)
         {
            _SafeStr_5131 = false;
            _SafeStr_5034.start();
         }
         else
         {
            if(_loc2_.text.length > _SafeStr_4978.length + 1)
            {
               if(_SafeStr_4549.allowPaste)
               {
                  _SafeStr_4549.setLastPasteTime();
               }
               else
               {
                  _loc2_.text = "";
               }
            }
            _SafeStr_4978 = _loc2_.text;
            if(!_SafeStr_5131)
            {
               _SafeStr_5131 = true;
               _SafeStr_5034.reset();
               _SafeStr_5034.start();
            }
            _SafeStr_5177.start();
            if(_SafeStr_4911 != null)
            {
               _SafeStr_4911.reset();
               _SafeStr_4911 = null;
            }
         }
      }
      
      private function checkSpecialKeywordForInput() : void
      {
         if(_SafeStr_4562 == null || _SafeStr_4562.text == "")
         {
            return;
         }
         var _loc2_:String = _SafeStr_4562.text;
         var _loc1_:String = _SafeStr_4549.selectedUserName;
         if(_loc2_ == _SafeStr_7282)
         {
            if(_loc1_.length > 0)
            {
               _SafeStr_4562.text += " " + _SafeStr_4549.selectedUserName;
               _SafeStr_4562.setSelection(_SafeStr_4562.text.length,_SafeStr_4562.text.length);
               _SafeStr_4978 = _SafeStr_4562.text;
            }
         }
      }
      
      private function onIdleTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_5131)
         {
            _SafeStr_6063 = false;
         }
         _SafeStr_5131 = false;
         sendTypingMessage();
      }
      
      private function onNuxIdleTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_4911 != null)
         {
            _SafeStr_4911.reset();
            _SafeStr_4911.removeEventListener("timerComplete",onNuxIdleTimerComplete);
            _SafeStr_4911 = null;
         }
         highlightChatInput();
      }
      
      private function onTypingTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_5131)
         {
            _SafeStr_6063 = true;
         }
         sendTypingMessage();
      }
      
      private function sendTypingMessage() : void
      {
         if(_SafeStr_4549 == null)
         {
            return;
         }
         if(_SafeStr_4549.messageListener == null)
         {
            return;
         }
         if(_SafeStr_4549.handler == null || _SafeStr_4549.handler.container == null || _SafeStr_4549.handler.container.roomSession == null)
         {
            return;
         }
         if(_SafeStr_4549.floodBlocked)
         {
            return;
         }
         var _loc1_:RoomWidgetChatTypingMessage = new RoomWidgetChatTypingMessage(_SafeStr_5131);
         _SafeStr_4549.messageListener.processWidgetMessage(_loc1_);
      }
      
      private function highlightChatInput() : void
      {
         _SafeStr_4562.text = widget.localizations.getLocalization("widgets.chatinput.mode.remind.noobie");
         _SafeStr_5060 = new Timer(500);
         _SafeStr_5060.addEventListener("timer",onChatReminderTimer);
         _SafeStr_5060.start();
         widget.windowManager.registerHintWindow("nux_chat_reminder",_SafeStr_4562);
         widget.windowManager.showHint("nux_chat_reminder");
      }
      
      private function onChatReminderTimer(param1:TimerEvent) : void
      {
         _SafeStr_8306 = _SafeStr_8306 + 1;
         if(_SafeStr_8306 % 2 != 0)
         {
            _SafeStr_4549.mainWindow.y -= 1;
         }
         else
         {
            _SafeStr_4549.mainWindow.y += 1;
         }
         if(_SafeStr_8306 >= 10)
         {
            _SafeStr_5060.reset();
            _SafeStr_5060 = null;
            _SafeStr_4549.mainWindow.y = 0;
            chatBarReminderShown();
         }
      }
      
      private function chatBarReminderShown() : void
      {
         widget.handler.container.config.setProperty("nux.chat.reminder.shown","1");
         if(_SafeStr_5060 != null)
         {
            _SafeStr_5060.reset();
         }
         widget.windowManager.hideHint();
         widget.windowManager.unregisterHintWindow("nux_chat_reminder");
      }
      
      private function setInputFieldFocus() : void
      {
         if(_SafeStr_4562 == null)
         {
            return;
         }
         if(_SafeStr_5060 != null)
         {
            chatBarReminderShown();
         }
         if(_SafeStr_7513)
         {
            _SafeStr_4562.text = "";
            _SafeStr_4562.textColor = 0;
            _SafeStr_4562.italic = false;
            _SafeStr_7513 = false;
            _SafeStr_4978 = "";
         }
         _SafeStr_4562.focus();
      }
      
      public function setInputFieldColor(param1:uint) : void
      {
         if(_SafeStr_4562 == null)
         {
            return;
         }
         _SafeStr_4562.textColor = param1;
         _SafeStr_4562.defaultTextFormat.color = param1;
      }
      
      private function sendChatFromInputField(param1:Boolean = false) : void
      {
         if(_SafeStr_4562 == null || _SafeStr_4562.text == "")
         {
            return;
         }
         var _loc7_:int = param1 ? 2 : 0;
         var _loc6_:String = _SafeStr_4562.text;
         var _loc4_:Array = _loc6_.split(" ");
         var _loc2_:String = "";
         var _loc5_:String = "";
         switch(_loc4_[0])
         {
            case _SafeStr_7282:
               _loc7_ = 1;
               _loc2_ = _loc4_[1];
               _loc5_ = _SafeStr_7282 + " " + _loc2_ + " ";
               _loc4_.shift();
               _loc4_.shift();
               break;
            case _chatModeIdShout:
               _loc7_ = 2;
               _loc4_.shift();
               break;
            case _SafeStr_10159:
               _loc7_ = 0;
               _loc4_.shift();
         }
         _loc6_ = _loc4_.join(" ");
         var _loc3_:int = 0;
         if(customChatStylesEnabled() && _SafeStr_4774 != null)
         {
            _loc3_ = _SafeStr_4774.selectedStyleId;
         }
         if(_SafeStr_4549 != null)
         {
            if(_SafeStr_5034.running)
            {
               _SafeStr_5034.reset();
            }
            if(_SafeStr_5177.running)
            {
               _SafeStr_5177.reset();
            }
            _SafeStr_4549.sendChat(_loc6_,_loc7_,_loc2_,_loc3_);
            _SafeStr_5131 = false;
            if(_SafeStr_6063)
            {
               sendTypingMessage();
            }
            _SafeStr_6063 = false;
         }
         if(_SafeStr_4562 != null)
         {
            _SafeStr_4562.text = _loc5_;
         }
         _SafeStr_4978 = _loc5_;
      }
      
      private function anotherFieldHasFocus() : Boolean
      {
         var _loc3_:Stage = null;
         var _loc2_:InteractiveObject = null;
         if(_SafeStr_4562 != null)
         {
            if(_SafeStr_4562.focused)
            {
               return false;
            }
         }
         var _loc1_:DisplayObject = _SafeStr_4632.context.getDesktopWindow().getDisplayObject();
         if(_loc1_ != null)
         {
            _loc3_ = _loc1_.stage;
            if(_loc3_ != null)
            {
               _loc2_ = _loc3_.focus;
               if(_loc2_ == null)
               {
                  return false;
               }
               if(_loc2_ is TextField)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _SafeStr_4549.handler.container.sessionDataManager;
      }
      
      private function createChatStyleSelectorMenuItems(param1:Array) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         if(!_SafeStr_4774)
         {
            _SafeStr_4774 = new ChatStyleSelector(this,_SafeCls_1828(_SafeStr_4632.findChildByName("styles")),sessionDataManager);
            _SafeStr_4774.gridColumns = _SafeCls_2916.clamp(param1.length / 6 + 1,4,6);
         }
         else
         {
            _SafeStr_4774.clear();
         }
         _loc4_ = param1.length - 1;
         while(_loc4_ >= 0)
         {
            _loc2_ = int(param1[_loc4_]);
            _SafeStr_4774.addItem(_loc2_,_SafeStr_4549.handler.container.freeFlowChat.chatStyleLibrary.getStyle(_loc2_).selectorPreview);
            _loc4_--;
         }
         _SafeStr_4774.initSelection();
         var _loc3_:int = _SafeStr_4549.handler.container.freeFlowChat.chatFontSizeMode;
         _SafeStr_4774.initFontSizeSelection(_loc3_);
      }
      
      public function get widget() : RoomChatInputWidget
      {
         return _SafeStr_4549;
      }
      
      public function get chatStyleMenuContainer() : _SafeCls_1828
      {
         return _SafeStr_8219;
      }
      
      public function getChatInputY() : int
      {
         if(!_window || !_window.findChildByName("chat_input_container"))
         {
            return 0;
         }
         var _loc1_:Point = new Point();
         _window.findChildByName("chat_input_container").getGlobalPosition(_loc1_);
         return _loc1_.y;
      }
      
      public function getChatWindowElements() : Array
      {
         return [_SafeStr_4632,_SafeStr_4562];
      }
      
      private function onHelpButtonMouseEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4549.roomUi.context.createLinkEvent("habbopages/chat/commands");
         }
         if(param1.type == "WME_OVER")
         {
            _SafeStr_5026.visible = true;
            _SafeStr_7138 = true;
            stopHelpButtonHideTimer();
         }
         else if(param1.type == "WME_OUT")
         {
            _SafeStr_7138 = false;
            startHelpButtonHideTimer();
         }
      }
      
      private function onHabbiconButtonMouseEvent(param1:WindowMouseEvent) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         if(param1.type == "WME_CLICK")
         {
            if(_SafeStr_4753)
            {
               hideChatStyleSelector();
               _SafeStr_4753.toggle();
               updateHabbiconUnseenCounter();
            }
            else
            {
               openHabbiconHub();
            }
         }
      }
      
      private function createOrUpdateHabbiconSelector() : void
      {
         if(!habbiconsEnabled())
         {
            if(_SafeStr_4753)
            {
               _SafeStr_4753.dispose();
               _SafeStr_4753 = null;
            }
            if(_SafeStr_7469)
            {
               _SafeStr_7469.visible = false;
            }
            unregisterHabbiconButtonListeners();
            unregisterHabbiconAssetsListener();
            clearHabbiconButtonSetIcon();
            return;
         }
         registerHabbiconButtonListeners();
         registerHabbiconAssetsListener();
         if(_SafeStr_4753 == null && _SafeStr_5167 && _SafeStr_7469)
         {
            _SafeStr_4753 = new HabbiconSelector(this,_SafeStr_5167,_SafeStr_7469);
         }
         updateHabbiconUnseenCounter();
         updateHabbiconButtonSetIcon();
      }
      
      public function openHabbiconHub() : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         if(habbiconController != null)
         {
            habbiconController.resetUnseenHabbicons();
         }
         updateHabbiconUnseenCounter();
         _SafeStr_4549.roomUi.context.createLinkEvent("habbicons/open");
      }
      
      public function hideHabbiconSelector() : void
      {
         if(_SafeStr_4753)
         {
            _SafeStr_4753.hide();
         }
      }
      
      public function hideChatStyleSelector() : void
      {
         if(_SafeStr_4774 != null)
         {
            _SafeStr_4774.hide();
         }
         else if(_SafeStr_8219 != null)
         {
            _SafeStr_8219.visible = false;
         }
      }
      
      public function hideTransientSelectors() : void
      {
         hideHabbiconSelector();
         hideChatStyleSelector();
      }
      
      public function insertHabbiconToken(param1:String) : void
      {
         if(!habbiconsEnabled() || _SafeStr_4562 == null || param1 == null || param1.length == 0)
         {
            return;
         }
         setInputFieldFocus();
         _SafeStr_4562.text += param1;
         _SafeStr_4562.setSelection(_SafeStr_4562.text.length,_SafeStr_4562.text.length);
         _SafeStr_4978 = _SafeStr_4562.text;
      }
      
      private function habbiconsEnabled() : Boolean
      {
         return _SafeStr_4549 != null && _SafeStr_4549.roomUi != null && _SafeStr_4549.roomUi.getBoolean("habbicons.enabled");
      }
      
      private function onUnseenItemsUpdated(param1:HabboUnseenItemsUpdatedEvent) : void
      {
         updateHabbiconUnseenCounter();
      }
      
      private function registerHabbiconButtonListeners() : void
      {
         var _loc1_:_SafeCls_1815 = habbiconController;
         if(_SafeStr_5559 == _loc1_)
         {
            return;
         }
         unregisterHabbiconButtonListeners();
         _SafeStr_5559 = _loc1_;
         if(_SafeStr_5559 != null)
         {
            _SafeStr_5559.addEventListener("hce_owned_habbicons_updated",onHabbiconButtonDataUpdated);
            _SafeStr_5559.addEventListener("hce_recent_habbicons_updated",onHabbiconButtonDataUpdated);
         }
      }
      
      private function unregisterHabbiconButtonListeners() : void
      {
         if(_SafeStr_5559 == null)
         {
            return;
         }
         _SafeStr_5559.removeEventListener("hce_owned_habbicons_updated",onHabbiconButtonDataUpdated);
         _SafeStr_5559.removeEventListener("hce_recent_habbicons_updated",onHabbiconButtonDataUpdated);
         _SafeStr_5559 = null;
      }
      
      private function registerHabbiconAssetsListener() : void
      {
         if(_SafeStr_7376)
         {
            return;
         }
         HabbiconAssetManager.addEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         _SafeStr_7376 = true;
      }
      
      private function unregisterHabbiconAssetsListener() : void
      {
         if(!_SafeStr_7376)
         {
            return;
         }
         HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         _SafeStr_7376 = false;
      }
      
      private function onHabbiconButtonDataUpdated(param1:Event) : void
      {
         updateHabbiconButtonSetIcon();
      }
      
      private function onHabbiconAssetsLoaded(param1:Event) : void
      {
         updateHabbiconButtonSetIcon();
      }
      
      private function updateHabbiconButtonSetIcon() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
         if(_SafeStr_5065 == null || !habbiconsEnabled())
         {
            clearHabbiconButtonSetIcon();
            return;
         }
         _loc2_ = resolveHabbiconButtonSetIconCollectionId();
         if(_loc2_ <= 0)
         {
            clearHabbiconButtonSetIcon();
            return;
         }
         if(_SafeStr_8332 == _loc2_ && _SafeStr_6589 != null)
         {
            _SafeStr_5065.visible = true;
            return;
         }
         _loc1_ = HabbiconAssetManager.getOutlinedCollectionIconBitmap(_loc2_);
         if(_loc1_ == null)
         {
            clearHabbiconButtonSetIcon();
            return;
         }
         setHabbiconButtonSetIconBitmap(_loc2_,_loc1_);
      }
      
      private function setHabbiconButtonSetIconBitmap(param1:int, param2:BitmapData) : void
      {
         var _loc3_:BitmapData = new BitmapData(param2.width,param2.height,true,0);
         _loc3_.copyPixels(param2,param2.rect,new Point(0,0),null,null,true);
         clearHabbiconButtonSetIcon();
         _SafeStr_8332 = param1;
         _SafeStr_6589 = _loc3_;
         _SafeStr_5065.bitmap = _SafeStr_6589;
         _SafeStr_5065.visible = true;
         _SafeStr_5065.invalidate();
      }
      
      private function clearHabbiconButtonSetIcon() : void
      {
         var _loc1_:BitmapData = _SafeStr_6589;
         _SafeStr_8332 = 0;
         _SafeStr_6589 = null;
         if(_SafeStr_5065 != null)
         {
            _SafeStr_5065.bitmap = null;
            _SafeStr_5065.visible = false;
            _SafeStr_5065.invalidate();
         }
         if(_loc1_ != null)
         {
            _loc1_.dispose();
         }
      }
      
      private function resolveHabbiconButtonSetIconCollectionId() : int
      {
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_1815 = habbiconController;
         if(_loc1_ == null || !_loc1_.hasLoadedShopData)
         {
            return 0;
         }
         _loc2_ = _loc1_.recentHabbiconIds;
         if(_loc2_ != null && _loc2_.length > 0)
         {
            _loc3_ = resolveCollectionIdForHabbicon(_loc1_,int(_loc2_[0]));
            if(_loc3_ > 0)
            {
               return _loc3_;
            }
         }
         return resolveDefaultHabbiconButtonCollectionId(_loc1_);
      }
      
      private function resolveCollectionIdForHabbicon(param1:_SafeCls_1815, param2:int) : int
      {
         var _loc3_:_SafeCls_2626 = null;
         var _loc4_:* = undefined;
         var _loc5_:* = null;
         if(param2 <= 0)
         {
            return 0;
         }
         _loc3_ = param1.tryGetShopItem(param2);
         if(_loc3_ != null && _loc3_.collectionId > 0)
         {
            return _loc3_.collectionId;
         }
         _loc4_ = param1.shopCollections;
         if(_loc4_ == null)
         {
            return 0;
         }
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_ != null && _loc5_._SafeStr_5049 == param2)
            {
               return _loc5_.collectionId;
            }
         }
         return 0;
      }
      
      private function resolveDefaultHabbiconButtonCollectionId(param1:_SafeCls_1815) : int
      {
         var _loc2_:Vector.<_SafeCls_3291> = param1.shopCollections;
         if(_loc2_ == null || _loc2_.length == 0)
         {
            return 0;
         }
         return _loc2_[0].collectionId;
      }
      
      private function updateHabbiconUnseenCounter() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1815 = null;
         var _loc3_:_SafeCls_1828 = null;
         var _loc4_:ITextWindow = null;
         if(_SafeStr_5167 == null || !habbiconsEnabled())
         {
            if(_SafeStr_5058 != null)
            {
               _SafeStr_5058.visible = false;
            }
            return;
         }
         if(_SafeStr_4753 != null && _SafeStr_4753.visible)
         {
            if(_SafeStr_5058 != null)
            {
               _SafeStr_5058.visible = false;
            }
            return;
         }
         _loc1_ = habbiconController;
         if(_loc1_ != null)
         {
            _loc2_ = _loc1_.unseenHabbiconCount;
         }
         if(_SafeStr_5058 == null)
         {
            _loc3_ = _SafeStr_5167 as _SafeCls_1828;
            if(_loc3_ == null)
            {
               return;
            }
            _SafeStr_5058 = _SafeStr_4549.windowManager.createUnseenItemCounter();
            _loc3_.addChild(_SafeStr_5058);
            _SafeStr_5058.x = _loc3_.width - _SafeStr_5058.width - 2;
            _SafeStr_5058.y = 2;
         }
         _loc4_ = _SafeStr_5058.findChildByName("count") as ITextWindow;
         if(_loc4_ != null)
         {
            _loc4_.caption = _loc2_.toString();
         }
         _SafeStr_5058.visible = _loc2_ > 0;
      }
      
      private function get habbiconController() : _SafeCls_1815
      {
         return _SafeStr_4549 != null && _SafeStr_4549.roomUi != null ? _SafeStr_4549.roomUi.habbiconController : null;
      }
      
      private function onInputHoverRegionMouseEvent(param1:WindowMouseEvent) : void
      {
         if(param1.type == "WME_OVER")
         {
            _SafeStr_5026.visible = true;
            stopHelpButtonHideTimer();
         }
         else if(param1.type == "WME_OUT" && !_SafeStr_7138)
         {
            startHelpButtonHideTimer();
         }
      }
      
      private function startHelpButtonHideTimer() : void
      {
         if(_SafeStr_5655 != null)
         {
            stopHelpButtonHideTimer();
         }
         _SafeStr_5655 = new Timer(400);
         _SafeStr_5655.addEventListener("timer",onHelpButtonHideTimer);
         _SafeStr_5655.start();
      }
      
      private function onHelpButtonHideTimer(param1:TimerEvent) : void
      {
         if(!_SafeStr_7138 && _SafeStr_5026)
         {
            _SafeStr_5026.visible = false;
         }
         stopHelpButtonHideTimer();
      }
      
      private function stopHelpButtonHideTimer() : void
      {
         if(!_SafeStr_5655)
         {
            return;
         }
         _SafeStr_5655.stop();
         _SafeStr_5655.removeEventListener("timer",onHelpButtonHideTimer);
         _SafeStr_5655 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1775 = "_-c16"
 * @identifier _SafeCls_1815 = "_-P1V"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafeCls_3789 = "_-S2v"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4562 = "_-RV"
 * @identifier _SafeStr_4632 = "_-w15"
 * @identifier _SafeStr_4753 = "_-Z2B"
 * @identifier _SafeStr_4774 = "_-t1Z"
 * @identifier _SafeStr_4911 = "_-mp"
 * @identifier _SafeStr_4978 = "_-T15"
 * @identifier _SafeStr_5026 = "_-V10"
 * @identifier _SafeStr_5034 = "_-kB"
 * @identifier _SafeStr_5049 = "_-Ev"
 * @identifier _SafeStr_5058 = "_-311"
 * @identifier _SafeStr_5060 = "_-11V"
 * @identifier _SafeStr_5065 = "_-B2e"
 * @identifier _SafeStr_5131 = "_-Q1g"
 * @identifier _SafeStr_5167 = "_-NF"
 * @identifier _SafeStr_5177 = "_-M2f"
 * @identifier _SafeStr_5272 = "_-ia"
 * @identifier _SafeStr_5559 = "_-X13"
 * @identifier _SafeStr_5655 = "_-iR"
 * @identifier _SafeStr_5958 = "_-R2h"
 * @identifier _SafeStr_6063 = "_-L2G"
 * @identifier _SafeStr_6589 = "_-C1S"
 * @identifier _SafeStr_6931 = "_-T2y"
 * @identifier _SafeStr_7138 = "_-S13"
 * @identifier _SafeStr_7282 = "_-9c"
 * @identifier _SafeStr_7376 = "_-u1e"
 * @identifier _SafeStr_7469 = "_-3y"
 * @identifier _SafeStr_7513 = "_-42Q"
 * @identifier _SafeStr_8219 = "_-F2f"
 * @identifier _SafeStr_8306 = "_-R1G"
 * @identifier _SafeStr_8332 = "_-10"
 * @identifier _SafeStr_8587 = "_-Z18"
 * @identifier _SafeStr_8775 = "_-3M"
 * @identifier _SafeStr_9680 = "_-D2"
 * @identifier _SafeStr_10159 = "_-h"
 * @identifier _SafeStr_11379 = "_-FI"
 */
