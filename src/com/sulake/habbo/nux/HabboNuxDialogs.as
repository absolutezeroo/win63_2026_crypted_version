package com.sulake.habbo.nux
{
   import _SafePkg_2937._SafeCls_2936;
   import _SafePkg_2937._SafeCls_3003;
   import _SafePkg_2678._SafeCls_2677;
   import _SafePkg_2678._SafeCls_3189;
   import _SafePkg_2678._SafeCls_3375;
   import _SafePkg_2667._SafeCls_2666;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_3895._SafeCls_3894;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabboNuxDialogs extends _SafeCls_50 implements ILinkEventTracker
   {
      
      protected var _communicationManager:_SafeCls_73;
      
      protected var _navigator:_SafeCls_93;
      
      protected var _windowManager:_SafeCls_63;
      
      protected var _localizationManager:_SafeCls_85;
      
      protected var _catalog:IHabboCatalog;
      
      protected var _sessionDataManager:ISessionDataManager;
      
      protected var _roomSessionManager:IRoomSessionManager;
      
      private var _SafeStr_4568:IConnection;
      
      private var _SafeStr_7137:NuxOfferOldUserView;
      
      private var _SafeStr_7164:NuxGiftSelectionView;
      
      private var _SafeStr_7240:NuxNoobRoomOfferView;
      
      private var _SafeStr_6162:Timer;
      
      public function HabboNuxDialogs(param1:_SafeCls_54, param2:uint, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false,[{
            "type":"RSE_STARTED",
            "callback":onRoomSessionEvent
         },{
            "type":"RSE_ENDED",
            "callback":onRoomSessionEvent
         }])]);
      }
      
      override public function dispose() : void
      {
         context.removeLinkEventTracker(this);
         if(_windowManager)
         {
            _windowManager = null;
         }
         destroyGiftSelectionView();
         destroyNoobRoomOfferView();
         destroyNuxOfferView();
         super.dispose();
      }
      
      override protected function initComponent() : void
      {
         _SafeStr_4568 = _communicationManager.connection;
         if(_SafeStr_4568)
         {
            _SafeStr_4568.addMessageEvent(new _SafeCls_3189(onNewUserExperienceNotCompleteMessage));
            _SafeStr_4568.addMessageEvent(new _SafeCls_2677(onNewUserExperienceGiftOfferMessage));
         }
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "nux/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         var _loc3_:* = _loc2_[1];
         if("lobbyoffer" !== _loc3_)
         {
            _SafeCls_51.log("HabboNuxDialogs unknown link-type received: " + _loc2_[1]);
         }
         else if(_loc2_.length > 2 && _loc2_[2] == "show")
         {
            createNoobRoomOfferView();
         }
         else
         {
            destroyNoobRoomOfferView();
         }
      }
      
      public function onVerify() : void
      {
         _SafeStr_4568.send(new _SafeCls_2666(0));
      }
      
      public function onReject() : void
      {
         _windowManager.confirm("${phone.number.never.again.confirm.title}","${phone.number.never.again.confirm.text}",0,onNeverAgainConfirmClose);
      }
      
      private function onNeverAgainConfirmClose(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK" && _SafeStr_4568)
         {
            destroyNuxOfferView();
            _SafeStr_4568.send(new _SafeCls_2666(2));
         }
      }
      
      public function onSendGetGifts(param1:Vector.<_SafeCls_3003>) : void
      {
         destroyGiftSelectionView();
         _SafeStr_4568.send(new _SafeCls_2936(param1));
      }
      
      private function onNewUserExperienceNotCompleteMessage(param1:_SafeCls_3189) : void
      {
         createNuxOfferView();
      }
      
      private function onNewUserExperienceGiftOfferMessage(param1:_SafeCls_2677) : void
      {
         var _loc2_:_SafeCls_3894 = param1.getParser();
         createGiftSelectionView(_loc2_.giftOptions);
      }
      
      private function onRoomSessionEvent(param1:RoomSessionEvent) : void
      {
         var _loc2_:* = 0;
         if(!getBoolean("nux.lobbies.enabled") || !_sessionDataManager.isRealNoob)
         {
            return;
         }
         if(param1.type == "RSE_STARTED" && param1.session && param1.session.roomId == _navigator.homeRoomId)
         {
            _loc2_ = uint(getInteger("nux.noob.lobby.popup.delay",70) * 1000);
            _SafeStr_6162 = new Timer(_loc2_,1);
            _SafeStr_6162.addEventListener("timer",createNoobRoomOfferView);
            _SafeStr_6162.start();
         }
         else
         {
            destroyNoobRoomOfferView();
         }
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get configuration() : _SafeCls_49
      {
         return this;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      private function createNuxOfferView() : void
      {
         destroyNuxOfferView();
         _SafeStr_7137 = new NuxOfferOldUserView(this);
      }
      
      public function destroyNuxOfferView() : void
      {
         if(_SafeStr_7137)
         {
            _SafeStr_7137.dispose();
            _SafeStr_7137 = null;
         }
      }
      
      private function createGiftSelectionView(param1:Vector.<_SafeCls_3375>) : void
      {
         destroyGiftSelectionView();
         _SafeStr_7164 = new NuxGiftSelectionView(this,param1);
      }
      
      private function destroyGiftSelectionView() : void
      {
         if(_SafeStr_7164)
         {
            _SafeStr_7164.dispose();
            _SafeStr_7164 = null;
         }
      }
      
      private function startNoobRoomOfferTimer() : void
      {
      }
      
      private function createNoobRoomOfferView(param1:TimerEvent = null) : void
      {
         if(!getBoolean("nux.lobbies.enabled") || !_sessionDataManager.isRealNoob)
         {
            return;
         }
         destroyNoobRoomOfferView();
         _SafeStr_7240 = new NuxNoobRoomOfferView(this);
         _SafeStr_4568.send(new _SafeCls_2175("NewNavigator","nux.offer.lobby","nux.offer.lobby"));
      }
      
      public function destroyNoobRoomOfferView() : void
      {
         if(_SafeStr_6162)
         {
            _SafeStr_6162.reset();
            _SafeStr_6162 = null;
         }
         if(_SafeStr_7240)
         {
            _SafeStr_7240.dispose();
            _SafeStr_7240 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2666 = "_-S26"
 * @identifier _SafeCls_2677 = "_-GB"
 * @identifier _SafeCls_2936 = "_-Ea"
 * @identifier _SafeCls_3003 = "_-I1b"
 * @identifier _SafeCls_3189 = "_-u12"
 * @identifier _SafeCls_3375 = "_-y1d"
 * @identifier _SafeCls_3894 = "_-rr"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_2667 = "_-A2C"
 * @identifier _SafePkg_2678 = "_-91c"
 * @identifier _SafePkg_2937 = "_-016"
 * @identifier _SafePkg_3895 = "_-O1d"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_6162 = "_-T1j"
 * @identifier _SafeStr_7137 = "_-BB"
 * @identifier _SafeStr_7164 = "_-p1l"
 * @identifier _SafeStr_7240 = "_-42F"
 */
