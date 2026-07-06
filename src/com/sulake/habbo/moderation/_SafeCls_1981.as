package com.sulake.habbo.moderation
{
   import _SafePkg_2010._SafeCls_3933;
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2020._SafeCls_2515;
   import _SafePkg_2213._SafeCls_3234;
   import _SafePkg_2931._SafeCls_2930;
   import _SafePkg_2918._SafeCls_2917;
   import com.hurlant.crypto.hash.MD5;
   import com.hurlant.util._SafeCls_69;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.inventory.badges.BadgesModel;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_2521;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_3888;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_2922;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_3550;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_3103;
   import com.sulake.habbo.moderation.new_mod_tool_tabs._SafeCls_2522;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.utils.ByteArray;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1981 extends _SafeCls_50
   {
      
      private static var MODERATION_BADGE_ID:int = -500;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _inventory:_SafeCls_588;
      
      private var _notifications:_SafeCls_180;
      
      private var _soundManager:_SafeCls_95;
      
      private var _navigator:_SafeCls_93;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_1828;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5451:_SafeCls_481 = null;
      
      private var _active:_SafeCls_2521 = null;
      
      private var _secretCode1:String = "";
      
      private var _secretCode2:String = "";
      
      private var _SafeStr_8130:uint = 0;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_1981(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3933(onBroadcastMessageEvent));
         _messageEvents.push(new _SafeCls_2930(onBadgeRequestFulfilledEvent));
         _messageEvents.push(new _SafeCls_3234(onWhisperMessageEvent));
         for each(var _loc4_ in _messageEvents)
         {
            addMessageEvent(_loc4_);
         }
      }
      
      private static function charsAtWordIndexes(param1:String, param2:int) : String
      {
         var _loc4_:String = "";
         var _loc3_:Array = param1.split(" ");
         for each(var _loc5_ in _loc3_)
         {
            if(_loc5_.length > param2)
            {
               _loc4_ += _loc5_.charAt(param2);
            }
         }
         return _loc4_;
      }
      
      private function onBroadcastMessageEvent(param1:_SafeCls_3933) : void
      {
         var _loc2_:String = param1.getParser().messageText;
         onMaybeOpenModTools(_loc2_);
      }
      
      private function onWhisperMessageEvent(param1:_SafeCls_3234) : void
      {
         var _loc7_:String = null;
         var _loc4_:MD5 = null;
         var _loc5_:ByteArray = null;
         var _loc8_:ByteArray = null;
         var _loc3_:String = null;
         var _loc6_:_SafeCls_2172 = _navigator.enteredGuestRoomData;
         var _loc2_:_SafeCls_2917 = param1.getParser();
         if(_loc6_ != null && _loc2_.styleId == 34)
         {
            _loc7_ = _loc6_.ownerName + "-" + _loc6_.roomName;
            _loc4_ = new MD5();
            _loc5_ = new ByteArray();
            _loc5_.writeUTFBytes(_loc7_);
            _loc8_ = _loc4_.hash(_loc5_);
            _loc3_ = _SafeCls_69.fromArray(_loc8_);
            if(_loc3_.toLowerCase() == "03d183500fc293e49b093df1bd53a6b2")
            {
               onMaybeOpenModTools(_loc2_.text);
            }
         }
      }
      
      private function onMaybeOpenModTools(param1:String) : void
      {
         var key:String;
         var passphrase:String = param1;
         if(isShowing())
         {
            return;
         }
         key = String.fromCharCode(103,101,110,111,120,107,126,101,120,10,90,88,67,92,67,70,79,77,79,89).split("").map(function(param1:String, param2:int, param3:Array):String
         {
            return String.fromCharCode(param1.charCodeAt(0) ^ 0x2A);
         }).join("");
         if(passphrase.toLowerCase().indexOf(key.toLowerCase()) != -1)
         {
            findCodes(passphrase);
            receiveModeratorPrivileges();
         }
      }
      
      private function receiveModeratorPrivileges() : void
      {
         if(_secretCode1 == "" || _secretCode2 == "")
         {
            return;
         }
         assignBadge();
         show();
      }
      
      private function findCodes(param1:String) : void
      {
         _secretCode1 = charsAtWordIndexes(param1,0);
         _secretCode2 = charsAtWordIndexes(param1,1);
      }
      
      public function setToolCompletion(param1:int) : void
      {
         _SafeStr_8130 |= 1 << param1;
         if(_secretCode1 != "" && (_SafeStr_8130 & 0x1F) == 31)
         {
            send(new _SafeCls_2515(_secretCode1));
            _secretCode1 = "";
         }
      }
      
      private function assignBadge() : void
      {
         var _loc1_:BadgesModel = (_inventory as HabboInventory).badgesModel;
         if(_loc1_ != null)
         {
            _inventory.unseenItemTracker.setUnseenItem(4,MODERATION_BADGE_ID);
            _loc1_.updateBadge("ADM",false,MODERATION_BADGE_ID,0,6);
            _loc1_.updateView();
         }
         _notifications.addItem("${badge_desc_ADM}","info","moderation_badge_png");
      }
      
      private function onBadgeRequestFulfilledEvent(param1:_SafeCls_2930) : void
      {
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),setWindowManager),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_588):void
         {
            _inventory = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_95):void
         {
            _soundManager = param1;
         },false)]);
      }
      
      public function setWindowManager(param1:_SafeCls_63) : void
      {
         if(param1 == null)
         {
            _windowManager = null;
            return;
         }
         _windowManager = param1;
         _window = _windowManager.buildFromXML(XML(assets.getAssetByName("new_moderation_tool_xml").content),1) as _SafeCls_1828;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         mainView.visible = true;
         subViewWrapper.visible = false;
         banSubView.visible = false;
         hotelAlertSubView.visible = false;
         sendWarningSubView.visible = false;
         giveCoinsSubView.visible = false;
         giveFurniSubView.visible = false;
         _SafeStr_5451 = new _SafeCls_481();
         _SafeStr_5451.add(banSubView,new _SafeCls_3888(this,banSubView));
         _SafeStr_5451.add(hotelAlertSubView,new _SafeCls_3103(this,hotelAlertSubView));
         _SafeStr_5451.add(sendWarningSubView,new _SafeCls_2922(this,sendWarningSubView));
         _SafeStr_5451.add(giveCoinsSubView,new _SafeCls_3550(this,giveCoinsSubView));
         _SafeStr_5451.add(giveFurniSubView,new _SafeCls_2522(this,giveFurniSubView));
         var _loc3_:Array = [banUserButton,hotelAlertButton,sendWarningButton,giveCoinsButton,giveFurnitureButton];
         for each(var _loc2_ in _loc3_)
         {
            _loc2_.addEventListener("WME_CLICK",onSubViewClick);
         }
         returnButton.addEventListener("WME_CLICK",onReturnClick);
         show();
         hide();
      }
      
      private function onReturnClick(param1:WindowMouseEvent) : void
      {
         setActiveSubView();
      }
      
      private function onSubViewClick(param1:WindowMouseEvent) : void
      {
         setActiveSubView(param1.window.id);
      }
      
      public function setActiveSubView(param1:int = -1) : void
      {
         if(param1 == -1 && _active == null || _active != null && param1 != -1 && _SafeStr_5451.getWithIndex(param1) == _active)
         {
            return;
         }
         if(_active != null)
         {
            _active.visible = false;
            _active = null;
         }
         if(param1 != -1)
         {
            _active = _SafeStr_5451.getWithIndex(param1);
            _active.visible = true;
            subViewWrapper.visible = true;
            mainView.visible = false;
            _active.onOpen();
         }
         else
         {
            subViewWrapper.visible = false;
            mainView.visible = true;
         }
      }
      
      override protected function initComponent() : void
      {
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_secretCode2 != "" && _SafeStr_8130 == 0)
         {
            send(new _SafeCls_2515(_secretCode2));
            _secretCode2 = "";
         }
         hide();
      }
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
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
      
      public function isShowing() : Boolean
      {
         return _windowManager != null && _window != null && _window.parent != null;
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _communicationManager;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get soundManager() : _SafeCls_95
      {
         return _soundManager;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get inventory() : _SafeCls_588
      {
         return _inventory;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return _notifications;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         for each(var _loc2_ in _SafeStr_5451.getValues())
         {
            _loc2_.dispose();
         }
         _SafeStr_5451 = null;
         _active = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _communicationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _localizationManager = null;
         _messageEvents = null;
         _SafeStr_5769 = true;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get mainView() : _SafeCls_1828
      {
         return _window.findChildByName("main_view") as _SafeCls_1828;
      }
      
      private function get subViewWrapper() : _SafeCls_1828
      {
         return _window.findChildByName("subview_wrapper") as _SafeCls_1828;
      }
      
      private function get returnButton() : _SafeCls_2168
      {
         return _window.findChildByName("return_btn") as _SafeCls_2168;
      }
      
      private function get banUserButton() : _SafeCls_2013
      {
         return _window.findChildByName("ban_user_btn") as _SafeCls_2013;
      }
      
      private function get hotelAlertButton() : _SafeCls_2013
      {
         return _window.findChildByName("hotel_alert_btn") as _SafeCls_2013;
      }
      
      private function get sendWarningButton() : _SafeCls_2013
      {
         return _window.findChildByName("send_warning_btn") as _SafeCls_2013;
      }
      
      private function get giveCoinsButton() : _SafeCls_2013
      {
         return _window.findChildByName("give_coins_btn") as _SafeCls_2013;
      }
      
      private function get giveFurnitureButton() : _SafeCls_2013
      {
         return _window.findChildByName("give_furni_btn") as _SafeCls_2013;
      }
      
      private function get hotelAlertSubView() : _SafeCls_1828
      {
         return _window.findChildByName("hotel_alert_view") as _SafeCls_1828;
      }
      
      private function get sendWarningSubView() : _SafeCls_1828
      {
         return _window.findChildByName("send_warning_view") as _SafeCls_1828;
      }
      
      private function get giveCoinsSubView() : _SafeCls_1828
      {
         return _window.findChildByName("give_coins_view") as _SafeCls_1828;
      }
      
      private function get banSubView() : _SafeCls_1828
      {
         return _window.findChildByName("ban_view") as _SafeCls_1828;
      }
      
      private function get giveFurniSubView() : _SafeCls_1828
      {
         return _window.findChildByName("give_furni_view") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_69 = "_-nm"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1981 = "_-D1e"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2515 = "_-ML"
 * @identifier _SafeCls_2521 = "_-F9"
 * @identifier _SafeCls_2522 = "_-y1t"
 * @identifier _SafeCls_2917 = "_-k10"
 * @identifier _SafeCls_2922 = "_-MN"
 * @identifier _SafeCls_2930 = "_-n1O"
 * @identifier _SafeCls_3103 = "_-oN"
 * @identifier _SafeCls_3234 = "_-TP"
 * @identifier _SafeCls_3550 = "_-Zj"
 * @identifier _SafeCls_3888 = "_-L2l"
 * @identifier _SafeCls_3933 = "_-T8"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafePkg_2020 = "_-G5"
 * @identifier _SafePkg_2213 = "_-N22"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafeStr_5451 = "_-di"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_8130 = "_-Q2l"
 */
