package com.sulake.habbo.freeflowchat
{
   import _SafePkg_2037._SafeCls_2036;
   import _SafePkg_2140._SafeCls_2139;
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_2091._SafeCls_2257;
   import _SafePkg_2091._SafeCls_2255;
   import _SafePkg_1710._SafeCls_1709;
   import _SafePkg_2213._SafeCls_2212;
   import _SafePkg_2102._SafeCls_2134;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.configuration.enum.HabboComponentFlags;
   import com.sulake.habbo.freeflowchat.data.ChatEventHandler;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.data.RoomSessionEventHandler;
   import com.sulake.habbo.freeflowchat.history.ChatHistoryBuffer;
   import com.sulake.habbo.freeflowchat.history.visualization.ChatHistoryScrollView;
   import com.sulake.habbo.freeflowchat.history.visualization.ChatHistoryTray;
   import com.sulake.habbo.freeflowchat.style._SafeCls_1946;
   import com.sulake.habbo.freeflowchat.viewer.ChatBubbleFactory;
   import com.sulake.habbo.freeflowchat.viewer.ChatFlowViewer;
   import com.sulake.habbo.freeflowchat.viewer.enum.ChatMarkup;
   import com.sulake.habbo.freeflowchat.viewer.simulation.ChatFlowStage;
   import com.sulake.habbo.freeflowchat.viewer.visualization.ManualNineSliceSprite;
   import com.sulake.habbo.freeflowchat.viewer.visualization.PooledChatBubble;
   import com.sulake.habbo.freeflowchat.viewer.visualization.style.ChatStyle;
   import com.sulake.habbo.game._SafeCls_60;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.moderation.IHabboModeration;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetRoomObjectMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboGameManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboModeration;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.getTimer;
   
   public class HabboFreeFlowChat extends _SafeCls_50 implements _SafeCls_70
   {
      
      private static const CHAT_FONT_SIZE_MODE_MIN:int = 0;
      
      private static const CHAT_FONT_SIZE_MODE_MAX:int = 4;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _roomEngine:IRoomEngine;
      
      private var _navigator:_SafeCls_93;
      
      private var _moderation:IHabboModeration;
      
      private var _roomUI:IRoomUI;
      
      private var _gameManager:_SafeCls_60;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _toolbar:IHabboToolbar;
      
      private var _communication:_SafeCls_73;
      
      private var _windowManager:_SafeCls_63;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _SafeStr_6810:ChatEventHandler;
      
      private var _SafeStr_6750:RoomSessionEventHandler;
      
      private var _SafeStr_5523:ChatHistoryBuffer;
      
      private var _SafeStr_4873:ChatFlowStage;
      
      private var _SafeStr_7026:ChatHistoryScrollView;
      
      private var _chatHistoryPulldown:ChatHistoryTray;
      
      private var _SafeStr_5275:ChatFlowViewer;
      
      private var _SafeStr_6339:ChatViewController;
      
      private var _SafeStr_5530:ChatBubbleFactory;
      
      private var _SafeStr_6406:Boolean = false;
      
      private var _isInRoom:Boolean = false;
      
      private var _SafeStr_8018:_SafeCls_1709;
      
      private var _SafeStr_6521:int = 1;
      
      private var _chatFontSizeMode:int = 0;
      
      private var _chatMode:int = 0;
      
      private var _chatBubbleWidth:int = 1;
      
      private var _SafeStr_5869:int = 1;
      
      private var _SafeStr_7573:int = 1;
      
      private var _SafeStr_7938:Boolean = false;
      
      public function HabboFreeFlowChat(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         refreshEffectiveChatSettings();
      }
      
      public static function getTimeStampNow() : String
      {
         var _loc1_:Date = new Date();
         var _loc2_:Number = _loc1_.getHours();
         var _loc4_:Number = _loc1_.getMinutes();
         var _loc3_:Number = _loc1_.getSeconds();
         var _loc5_:String = _loc2_ < 10 ? "0" + _loc2_ : _loc2_.toString();
         _loc5_ = _loc5_ + ":" + (_loc4_ < 10 ? "0" + _loc4_ : _loc4_.toString());
         return _loc5_ + ":" + (_loc3_ < 10 ? "0" + _loc3_ : _loc3_.toString());
      }
      
      public static function create9SliceSprite(param1:Rectangle, param2:BitmapData) : Sprite
      {
         var _loc8_:int = 0;
         var _loc5_:Number = NaN;
         var _loc9_:int = 0;
         var _loc7_:Sprite = new Sprite();
         var _loc3_:Array = [param1.left,param1.right,param2.width];
         var _loc4_:Array = [param1.top,param1.bottom,param2.height];
         _loc7_.graphics.clear();
         var _loc6_:Number = 0;
         _loc8_ = 0;
         while(_loc8_ < 3)
         {
            _loc5_ = 0;
            _loc9_ = 0;
            while(_loc9_ < 3)
            {
               _loc7_.graphics.beginBitmapFill(param2);
               _loc7_.graphics.drawRect(_loc6_,_loc5_,_loc3_[_loc8_] - _loc6_,_loc4_[_loc9_] - _loc5_);
               _loc7_.graphics.endFill();
               _loc5_ = Number(_loc4_[_loc9_]);
               _loc9_++;
            }
            _loc6_ = Number(_loc3_[_loc8_]);
            _loc8_++;
         }
         _loc7_.scale9Grid = param1;
         return _loc7_;
      }
      
      public static function createPixelPerfect9SliceSprite(param1:Rectangle, param2:BitmapData) : Sprite
      {
         return new ManualNineSliceSprite(param1,param2);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderManager = param1;
         },false),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         },false),new ComponentDependency(new IIDHabboModeration(),function(param1:IHabboModeration):void
         {
            _moderation = param1;
         },false),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false),new ComponentDependency(new IIDHabboGameManager(),function(param1:_SafeCls_60):void
         {
            _gameManager = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         },false),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         },false)]);
      }
      
      override protected function initComponent() : void
      {
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2212(onRoomChatSettings));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2099(onGuestRoomData));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2139(onAccountPreferences));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2036(onPerkAllowances));
         _communication.addHabboConnectionMessageEvent(new _SafeCls_2134(onRoomEnter));
      }
      
      private function onPerkAllowances(param1:_SafeCls_2036) : void
      {
         var _loc2_:Boolean = _SafeStr_6406;
         _SafeStr_6406 = true;
         if(!_loc2_ && _SafeStr_6406)
         {
            _SafeStr_5530 = new ChatBubbleFactory(this);
            _SafeStr_6810 = new ChatEventHandler(this);
            _SafeStr_6750 = new RoomSessionEventHandler(this);
            _SafeStr_5523 = new ChatHistoryBuffer(this);
            if(_isInRoom)
            {
               roomEntered();
            }
         }
         else if(_loc2_ && !_SafeStr_6406)
         {
            if(_SafeStr_5530)
            {
               _SafeStr_5530.dispose();
               _SafeStr_5530 = null;
            }
            if(_SafeStr_6810)
            {
               _SafeStr_6810.dispose();
               _SafeStr_6810 = null;
            }
            if(_SafeStr_6750)
            {
               _SafeStr_6750.dispose();
               _SafeStr_6750 = null;
            }
            if(_SafeStr_5523)
            {
               _SafeStr_5523.dispose();
               _SafeStr_5523 = null;
            }
            roomLeft();
         }
      }
      
      private function onGuestRoomData(param1:_SafeCls_2099) : void
      {
         if(_SafeStr_5523 && !_SafeStr_7938)
         {
            _SafeStr_5523.insertRoomChange(param1.getParser().data);
         }
         _SafeStr_7938 = true;
         if(param1.getParser().chatSettings != null)
         {
            _SafeStr_7573 = param1.getParser().chatSettings.floodSensitivity;
            refreshEffectiveChatSettings();
         }
         if(_SafeStr_4873)
         {
            _SafeStr_4873.refreshSettings();
         }
      }
      
      private function onRoomEnter(param1:_SafeCls_2134) : void
      {
         _SafeStr_7938 = false;
         clear();
      }
      
      private function onRoomChatSettings(param1:_SafeCls_2212) : void
      {
         _SafeStr_7573 = param1.getParser().chatSettings != null ? param1.getParser().chatSettings.floodSensitivity : 1;
         refreshEffectiveChatSettings();
         if(_isInRoom && _SafeStr_4873)
         {
            _SafeStr_4873.refreshSettings();
         }
      }
      
      private function onAccountPreferences(param1:_SafeCls_2139) : void
      {
         _SafeStr_6521 = param1.getParser().preferedChatStyle;
         _chatFontSizeMode = clampChatFontSizeMode(param1.getParser().chatSizePreference);
         _chatMode = sanitizeChatMode(param1.getParser().chatMode);
         _chatBubbleWidth = sanitizeChatBubbleWidth(param1.getParser().chatBubbleWidth);
         _SafeStr_5869 = sanitizeChatScrollSpeed(param1.getParser().chatScrollSpeed);
         refreshEffectiveChatSettings();
         if(_isInRoom && _SafeStr_4873)
         {
            _SafeStr_4873.refreshSettings();
         }
      }
      
      public function getRoomChangeBitmap() : BitmapData
      {
         return BitmapData(assets.getAssetByName("room_change").content);
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
      
      public function get gameManager() : _SafeCls_60
      {
         return _gameManager;
      }
      
      public function get localizations() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function roomEntered() : void
      {
         _isInRoom = true;
         if(_SafeStr_6406 && _SafeStr_5530 && _SafeStr_6810 && _SafeStr_6750)
         {
            _SafeStr_4873 = new ChatFlowStage(this);
            _SafeStr_5275 = new ChatFlowViewer(this,_SafeStr_4873);
            _SafeStr_7026 = new ChatHistoryScrollView(this,_SafeStr_5523);
            _chatHistoryPulldown = new ChatHistoryTray(this,_SafeStr_7026);
            _SafeStr_6339 = new ChatViewController(this,_SafeStr_5275,_chatHistoryPulldown);
         }
      }
      
      public function roomLeft() : void
      {
         if(_chatHistoryPulldown)
         {
            _chatHistoryPulldown.dispose();
            _chatHistoryPulldown = null;
         }
         if(_SafeStr_7026)
         {
            _SafeStr_7026.dispose();
            _chatHistoryPulldown = null;
         }
         if(_SafeStr_5275)
         {
            _SafeStr_5275.dispose();
            _SafeStr_5275 = null;
         }
         if(_SafeStr_4873)
         {
            _SafeStr_4873.dispose();
            _SafeStr_4873 = null;
         }
         if(_SafeStr_6339)
         {
            _SafeStr_6339.dispose();
            _SafeStr_6339 = null;
         }
         _isInRoom = false;
      }
      
      private function fixHtml(param1:ChatItem, param2:ChatStyle) : void
      {
         if(!param2.allowHTML)
         {
            param1.text = param1.text.replace(/</g,"&lt;").replace(/>/g,"&gt;");
            param1.text = param1.text.replace(/&#[0-9]+;/g,"");
            param1.text = param1.text.replace(/&#x[0-9]+;/g,"");
         }
         var _loc3_:uint = uint(param2.textFormat && param2.textFormat.color != null ? uint(param2.textFormat.color) : 0);
         if(param2.isNotification)
         {
            param1.text = ChatMarkup.applyToElements(param1.text,_loc3_);
         }
         param1.text = ChatMarkup.applyColourToChat(param1.text,_loc3_);
      }
      
      public function insertChat(param1:ChatItem) : void
      {
         var _loc2_:PooledChatBubble = null;
         var _loc4_:Point = null;
         if(!_SafeStr_6406 || !_SafeStr_5523 || !_SafeStr_4873)
         {
            return;
         }
         var _loc3_:ChatStyle = ChatStyle(chatStyleLibrary.getStyle(param1.style));
         fixHtml(param1,_loc3_);
         _SafeStr_5523.insertChat(param1);
         try
         {
            _loc2_ = _SafeStr_5530.getNewChatBubble(param1);
         }
         catch(e:Error)
         {
            if(e.errorID == 2015)
            {
               return;
            }
            throw e;
         }
         _loc4_ = _SafeStr_4873.insertBubble(_loc2_);
         _SafeStr_5275.insertBubble(_loc2_,_loc4_);
      }
      
      public function getScreenPointFromRoomLocation(param1:int, param2:IVector3d) : Point
      {
         var _loc9_:Point = null;
         var _loc5_:Point = null;
         if(_roomEngine == null || _SafeStr_5275 == null || _SafeStr_5275.rootDisplayObject.stage == null)
         {
            return ZERO_POINT;
         }
         var _loc3_:int = HabboComponentFlags.isRoomViewerMode(flags) ? 1 : -1;
         var _loc8_:IRoomGeometry = roomEngine.getRoomCanvasGeometry(param1,_loc3_);
         var _loc7_:Number = roomEngine.getRoomCanvasScale(param1);
         var _loc6_:Number = _SafeStr_5275.rootDisplayObject.stage.stageWidth * _loc7_ / 2;
         var _loc4_:Number = _SafeStr_5275.rootDisplayObject.stage.stageHeight * _loc7_ / 2;
         if(_loc8_ != null && param2 != null)
         {
            _loc9_ = _loc8_.getScreenPoint(param2);
            if(_loc9_ != null)
            {
               _loc6_ += _loc9_.x * _loc7_;
               _loc4_ += _loc9_.y * _loc7_;
               _loc5_ = roomEngine.getRoomCanvasScreenOffset(param1);
               if(_loc5_ != null)
               {
                  _loc6_ += _loc5_.x;
                  _loc4_ += _loc5_.y;
               }
            }
         }
         return new Point(_loc6_,_loc4_);
      }
      
      public function get chatFlowViewer() : ChatFlowViewer
      {
         return _SafeStr_5275;
      }
      
      public function get chatBubbleFactory() : ChatBubbleFactory
      {
         return _SafeStr_5530;
      }
      
      public function get chatHistoryScrollView() : ChatHistoryScrollView
      {
         return _SafeStr_7026;
      }
      
      public function get displayObject() : DisplayObject
      {
         if(_SafeStr_6339)
         {
            return _SafeStr_6339.rootDisplayObject;
         }
         return null;
      }
      
      public function disableRoomMouseEventsLeftOfX(param1:int) : void
      {
         _roomEngine.mouseEventsDisabledLeftToX = param1;
      }
      
      public function selectAvatarWithChatItem(param1:ChatItem) : void
      {
         selectAvatar(param1.roomId,param1.userId);
      }
      
      public function selectAvatar(param1:int, param2:int) : void
      {
         var _loc5_:_SafeCls_1826 = null;
         var _loc4_:_SafeCls_1826 = null;
         if(_roomUI == null)
         {
            return;
         }
         var _loc3_:IRoomDesktop = _roomUI.desktop;
         _loc3_.processWidgetMessage(new RoomWidgetRoomObjectMessage("RWROM_GET_OBJECT_INFO",param2,100));
         roomEngine.selectAvatar(param1,param2);
         var _loc6_:IRoomSession = _roomSessionManager.getSession(param1);
         if(_loc6_)
         {
            _loc5_ = _loc6_.userDataManager.getUserDataByIndex(param2);
            if(_loc5_ != null)
            {
               _loc4_ = _roomSessionManager.getSession(param1).userDataManager.getUserDataByIndex(param2);
               if(_loc4_ && _moderation)
               {
                  _moderation.userSelected(_loc5_.webID,_loc4_.name);
               }
            }
         }
      }
      
      public function get roomChatSettings() : _SafeCls_1709
      {
         return _SafeStr_8018;
      }
      
      public function get roomChatBorderLimited() : Boolean
      {
         if(_SafeStr_8018)
         {
            return _SafeStr_8018.mode == 1;
         }
         return false;
      }
      
      public function clickHasToPropagate(param1:MouseEvent) : Boolean
      {
         return _roomUI ? _roomUI.mouseEventPositionHasContextMenu(param1) : false;
      }
      
      public function get chatStyleLibrary() : _SafeCls_1946
      {
         return _SafeStr_5530 ? _SafeStr_5530.chatStyleLibrary : null;
      }
      
      public function get preferedChatStyle() : int
      {
         return _SafeStr_6521;
      }
      
      public function set preferedChatStyle(param1:int) : void
      {
         _SafeStr_6521 = param1;
         _communication.connection.send(new _SafeCls_2257(_SafeStr_6521,_chatFontSizeMode));
      }
      
      public function get chatFontSizeMode() : int
      {
         return _chatFontSizeMode;
      }
      
      public function set chatFontSizeMode(param1:int) : void
      {
         param1 = clampChatFontSizeMode(param1);
         _chatFontSizeMode = param1;
         _communication.connection.send(new _SafeCls_2257(_SafeStr_6521,_chatFontSizeMode));
      }
      
      public function get chatMode() : int
      {
         return _chatMode;
      }
      
      public function set chatMode(param1:int) : void
      {
         updateChatPreferences(param1,_chatBubbleWidth,_SafeStr_5869);
      }
      
      public function get chatBubbleWidth() : int
      {
         return _chatBubbleWidth;
      }
      
      public function set chatBubbleWidth(param1:int) : void
      {
         updateChatPreferences(_chatMode,param1,_SafeStr_5869);
      }
      
      public function get chatScrollSpeed() : int
      {
         return _SafeStr_5869;
      }
      
      public function set chatScrollSpeed(param1:int) : void
      {
         updateChatPreferences(_chatMode,_chatBubbleWidth,param1);
      }
      
      public function updateChatPreferences(param1:int, param2:int, param3:int) : void
      {
         param1 = sanitizeChatMode(param1);
         param2 = sanitizeChatBubbleWidth(param2);
         param3 = sanitizeChatScrollSpeed(param3);
         if(_chatMode == param1 && _chatBubbleWidth == param2 && _SafeStr_5869 == param3)
         {
            return;
         }
         _chatMode = param1;
         _chatBubbleWidth = param2;
         _SafeStr_5869 = param3;
         refreshEffectiveChatSettings();
         refreshChatSettings();
         sendChatPreferences();
      }
      
      public function get chatFontSizeScale() : Number
      {
         switch(_chatFontSizeMode - 1)
         {
            case 0:
               return 1.15;
            case 1:
               return 1.3;
            case 2:
               return 1.5;
            case 3:
               return 1.75;
            default:
               return 1;
         }
      }
      
      private function clampChatFontSizeMode(param1:int) : int
      {
         if(param1 < 0)
         {
            return 0;
         }
         if(param1 > 4)
         {
            return 4;
         }
         return param1;
      }
      
      private function refreshEffectiveChatSettings() : void
      {
         _SafeStr_8018 = new _SafeCls_1709(_chatMode,_chatBubbleWidth,_SafeStr_5869,_SafeStr_7573);
      }
      
      private function refreshChatSettings() : void
      {
         if(_isInRoom && _SafeStr_4873)
         {
            _SafeStr_4873.refreshSettings();
         }
      }
      
      private function sendChatPreferences() : void
      {
         _communication.connection.send(new _SafeCls_2255(_chatMode,_chatBubbleWidth,_SafeStr_5869));
      }
      
      private function sanitizeChatMode(param1:int) : int
      {
         switch(param1)
         {
            case 0:
            case 1:
               return param1;
            default:
               return 0;
         }
      }
      
      private function sanitizeChatBubbleWidth(param1:int) : int
      {
         switch(param1)
         {
            case 0:
            case 1:
            case 2:
               return param1;
            default:
               return 1;
         }
      }
      
      private function sanitizeChatScrollSpeed(param1:int) : int
      {
         switch(param1)
         {
            case 0:
            case 1:
            case 2:
               return param1;
            default:
               return 1;
         }
      }
      
      public function clear() : void
      {
         if(_SafeStr_4873)
         {
            _SafeStr_4873.clear();
         }
      }
      
      public function toggleVisibility() : void
      {
         if(!_SafeStr_6406 || !_chatHistoryPulldown)
         {
            return;
         }
         _chatHistoryPulldown.toggleHistoryVisibility();
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_chatHistoryPulldown != null)
         {
            _chatHistoryPulldown.visible = param1;
         }
      }
      
      public function isNotificationStyle(param1:int) : Boolean
      {
         var _loc2_:ChatStyle = chatStyleLibrary.getStyle(param1) as ChatStyle;
         return _loc2_ != null && _loc2_.isNotification;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function createPreviewBitmap(param1:String, param2:int) : BitmapData
      {
         var _loc6_:ChatStyle = chatStyleLibrary.getStyle(param2) as ChatStyle;
         if(_loc6_ == null)
         {
            return null;
         }
         var _loc3_:RoomSessionChatEvent = new RoomSessionChatEvent("RSCE_CHAT_EVENT",null,-1,"",0);
         var _loc4_:ChatItem = new ChatItem(_loc3_,getTimer(),null,0,null,null,null,param1);
         var _loc5_:PooledChatBubble = new PooledChatBubble(this);
         _loc5_.chatItem = _loc4_;
         _loc5_.face = null;
         _loc5_.style = _loc6_;
         _loc5_.recreate(param1,0,false);
         var _loc7_:BitmapData = new BitmapData(_loc5_.width,_loc5_.height,true,0);
         _loc7_.draw(_loc5_);
         return _loc7_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_60 = "_-io"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1709 = "_-eF"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1946 = "_-Md"
 * @identifier _SafeCls_2036 = "_-z1A"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2139 = "_-L1L"
 * @identifier _SafeCls_2212 = "_-Nt"
 * @identifier _SafeCls_2255 = "_-hi"
 * @identifier _SafeCls_2257 = "_-D14"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2037 = "_-02n"
 * @identifier _SafePkg_2091 = "_-M1e"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2140 = "_-G1B"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafeStr_4873 = "_-d1x"
 * @identifier _SafeStr_5275 = "_-vl"
 * @identifier _SafeStr_5523 = "_-62A"
 * @identifier _SafeStr_5530 = "_-u17"
 * @identifier _SafeStr_5869 = "_-51u"
 * @identifier _SafeStr_6339 = "_-k3"
 * @identifier _SafeStr_6406 = "_-mk"
 * @identifier _SafeStr_6521 = "_-wh"
 * @identifier _SafeStr_6750 = "_-a2d"
 * @identifier _SafeStr_6810 = "_-N2a"
 * @identifier _SafeStr_7026 = "_-Y1R"
 * @identifier _SafeStr_7573 = "_-1k"
 * @identifier _SafeStr_7938 = "_-88"
 * @identifier _SafeStr_8018 = "_-58"
 */
