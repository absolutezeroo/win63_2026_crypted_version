package com.sulake.habbo.session
{
   import _SafePkg_2222._SafeCls_2221;
   import _SafePkg_1731._SafeCls_2315;
   import _SafePkg_1731._SafeCls_2306;
   import _SafePkg_1731._SafeCls_1995;
   import _SafePkg_1731._SafeCls_2022;
   import _SafePkg_1929._SafeCls_2030;
   import _SafePkg_1737._SafeCls_1736;
   import _SafePkg_1781._SafeCls_1780;
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_2024._SafeCls_2023;
   import _SafePkg_2024._SafeCls_2313;
   import _SafePkg_2024._SafeCls_2210;
   import _SafePkg_1869._SafeCls_1868;
   import _SafePkg_2140._SafeCls_2139;
   import _SafePkg_2018._SafeCls_2017;
   import _SafePkg_2091._SafeCls_2090;
   import _SafePkg_1735._SafeCls_1734;
   import _SafePkg_1891._SafeCls_1890;
   import _SafePkg_1891._SafeCls_2001;
   import _SafePkg_1891._SafeCls_1994;
   import _SafePkg_2240._SafeCls_2239;
   import _SafePkg_2152._SafeCls_2151;
   import _SafePkg_1789._SafeCls_1848;
   import _SafePkg_1789._SafeCls_1969;
   import _SafePkg_1789._SafeCls_1865;
   import _SafePkg_1759._SafeCls_2167;
   import _SafePkg_1759._SafeCls_1758;
   import _SafePkg_2102._SafeCls_2316;
   import _SafePkg_1744._SafeCls_1743;
   import _SafePkg_1708._SafeCls_2080;
   import _SafePkg_1708._SafeCls_2301;
   import _SafePkg_1708._SafeCls_1924;
   import _SafePkg_1910._SafeCls_1909;
   import _SafePkg_1927._SafeCls_1926;
   import _SafePkg_1835._SafeCls_2320;
   import _SafePkg_1835._SafeCls_1834;
   import _SafePkg_1835._SafeCls_1866;
   import _SafePkg_1835._SafeCls_1978;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.session.events.MysteryBoxKeysUpdateEvent;
   import com.sulake.habbo.session.events.SessionDataPreferencesEvent;
   import com.sulake.habbo.session.events.SessionDataToWidgetEvent;
   import com.sulake.habbo.session.events.UserNameUpdateEvent;
   import com.sulake.habbo.session.furniture.FurnitureDataParser;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.furniture._SafeCls_81;
   import com.sulake.habbo.session.product.ProductDataParser;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.session.product._SafeCls_80;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.*;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.utils.Dictionary;
   
   public class SessionDataManager extends _SafeCls_50 implements ISessionDataManager
   {
      
      public static const _SafeStr_9614:uint = 1;
      
      private var _communication:_SafeCls_73;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _notifications:_SafeCls_180;
      
      private var _SafeStr_5837:PerkManager;
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_4645:String;
      
      private var _realName:String;
      
      private var _SafeStr_10132:int = 0;
      
      private var _SafeStr_5477:int = 0;
      
      private var _SafeStr_7464:int = 0;
      
      private var _SafeStr_8823:int = 0;
      
      private var _SafeStr_5665:int = 0;
      
      private var _SafeStr_6478:Boolean = true;
      
      private var _nftChatStyles:Vector.<int>;
      
      private var _purchasableChatStyles:Vector.<int>;
      
      private var _systemOpen:Boolean;
      
      private var _SafeStr_10072:Boolean;
      
      private var _SafeStr_4946:Dictionary;
      
      private var _SafeStr_5248:ProductDataParser;
      
      private var _floorItems:_SafeCls_481;
      
      private var _wallItems:_SafeCls_481;
      
      private var _SafeStr_5519:_SafeCls_481;
      
      private var _SafeStr_5511:_SafeCls_481;
      
      private var _SafeStr_5781:FurnitureDataParser;
      
      private var _SafeStr_4921:FurnitureDataParser;
      
      private var _SafeStr_5321:BadgeImageManager;
      
      private var _SafeStr_7936:FurniIconImageManager;
      
      private var _SafeStr_8878:HabboGroupInfoManager;
      
      private var _SafeStr_7177:IgnoredUsersManager;
      
      private var _SafeStr_5770:BlockedUsersManager;
      
      private var _localization:_SafeCls_85;
      
      private var _SafeStr_7748:Boolean = false;
      
      private var _productDataListeners:Array;
      
      private var _furniDataListeners:Array;
      
      private var _SafeStr_8008:int;
      
      private var _SafeStr_8599:int;
      
      private var _SafeStr_8708:int = 0;
      
      private var _SafeStr_7635:int = -1;
      
      private var _isAmbassador:Boolean;
      
      private var _SafeStr_9778:Boolean;
      
      private var _SafeStr_7736:Boolean;
      
      private var _SafeStr_5274:int;
      
      private var _accountSafetyLocked:Boolean = false;
      
      private var _mysteryBoxColor:String;
      
      private var _mysteryKeyColor:String;
      
      private var _SafeStr_9847:Boolean = false;
      
      private var _SafeStr_7327:Boolean = false;
      
      private var _newFurniDataHash:String = null;
      
      public function SessionDataManager(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         },(flags & 1) == 0),new ComponentDependency(new IIDHabboConfigurationManager(),null,true,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         },false),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         },false)]);
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         _SafeStr_4946 = new Dictionary();
         _floorItems = new _SafeCls_481();
         _wallItems = new _SafeCls_481();
         _SafeStr_5519 = new _SafeCls_481();
         _SafeStr_5511 = new _SafeCls_481();
         initFurnitureData();
         initProductData();
         initBadgeImageManager();
         initFurniIconImageManager();
      }
      
      override protected function initComponent() : void
      {
         if(_communication)
         {
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1995(onAccountSafetyLockStatusChanged));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1758(onFigureUpdate));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1734(onPetRespectFailed));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2210(onPurchasableChatStyleChanged));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2017(onAvailabilityStatus));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2301(onUserRights));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2221(onMysteryBoxKeys));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2306(onUserNameChange));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2316(onUserChange));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_1924(onUserObject));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2315(onEmailStatus));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2022(onInClientLink));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2139(onAccountPreferences));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2030(onRoomReady) as IMessageEvent);
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2023(onPurchasableChatStyles));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2167(onChangeUserNameResult));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2080(onNoobnessLevelEvent));
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2313(onNftChatStyles));
         }
         _SafeStr_8878 = new HabboGroupInfoManager(this);
         _SafeStr_7177 = new IgnoredUsersManager(this);
         _SafeStr_5770 = new BlockedUsersManager(this);
         _SafeStr_5837 = new PerkManager(this);
         _productDataListeners = [];
         _furniDataListeners = [];
         if(_communication)
         {
            initSessionData();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_floorItems)
         {
            _floorItems.dispose();
            _floorItems = null;
         }
         if(_SafeStr_5519)
         {
            _SafeStr_5519.dispose();
            _SafeStr_5519 = null;
         }
         if(_SafeStr_5511)
         {
            _SafeStr_5511.dispose();
            _SafeStr_5511 = null;
         }
         if(_SafeStr_5770)
         {
            _SafeStr_5770.dispose();
            _SafeStr_5770 = null;
         }
         if(_SafeStr_5837)
         {
            _SafeStr_5837.dispose();
            _SafeStr_5837 = null;
         }
         _furniDataListeners = null;
         if(_SafeStr_5781)
         {
            _SafeStr_5781.dispose();
            _SafeStr_5781 = null;
         }
         if(_SafeStr_4921)
         {
            _SafeStr_4921.removeEventListener("FDP_furniture_data_ready",onFurnitureReady);
            _SafeStr_4921.dispose();
            _SafeStr_4921 = null;
         }
         if(_SafeStr_5248)
         {
            _SafeStr_5248.removeEventListener("PDP_product_data_ready",onProductsReady);
            _SafeStr_5248.dispose();
            _SafeStr_5248 = null;
         }
         super.dispose();
      }
      
      private function initSessionData() : void
      {
         _SafeStr_7177.initIgnoreList();
         _SafeStr_5770.initBlockList();
         send(new _SafeCls_1848());
         send(new _SafeCls_1780());
         getIncomeRewardStatus();
      }
      
      private function initBadgeImageManager() : void
      {
         if(_SafeStr_5321 != null)
         {
            return;
         }
         _SafeStr_5321 = new BadgeImageManager(assets,events,this);
      }
      
      private function initFurniIconImageManager() : void
      {
         if(_SafeStr_7936 != null)
         {
            return;
         }
         _SafeStr_7936 = new FurniIconImageManager(assets,events,this,this);
      }
      
      private function initFurnitureData(param1:Boolean = true) : void
      {
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         if(_SafeStr_4921)
         {
            _SafeStr_4921.dispose();
            _SafeStr_4921 = null;
         }
         _SafeStr_4921 = new FurnitureDataParser(_floorItems,_wallItems,_SafeStr_5519,_SafeStr_5511,_localization,param1);
         _SafeStr_4921.addEventListener("FDP_furniture_data_ready",onFurnitureReady);
         if(propertyExists("furnidata.load.url"))
         {
            _loc3_ = getProperty("furnidata.load.url");
            if(_newFurniDataHash != null)
            {
               _loc4_ = _loc3_.lastIndexOf("/");
               _loc2_ = _loc3_.substring(0,_loc4_);
               _SafeStr_4921.loadData(_loc2_ + "/" + _newFurniDataHash);
            }
            else
            {
               _SafeStr_4921.loadData(_loc3_);
            }
         }
      }
      
      private function initProductData() : void
      {
         if(_SafeStr_5248)
         {
            _SafeStr_5248.dispose();
            _SafeStr_5248 = null;
         }
         var _loc1_:String = getProperty("productdata.load.url");
         _SafeStr_5248 = new ProductDataParser(_loc1_,_SafeStr_4946);
         _SafeStr_5248.addEventListener("PDP_product_data_ready",onProductsReady);
      }
      
      private function onFurnitureReady(param1:Event = null) : void
      {
         _SafeStr_4921.removeEventListener("FDP_furniture_data_ready",onFurnitureReady);
         if(_SafeStr_5781)
         {
            _SafeStr_5781.dispose();
            _SafeStr_5781 = null;
         }
         _SafeStr_5781 = _SafeStr_4921;
         _SafeStr_4921 = null;
         _SafeStr_9847 = true;
         if(!_SafeStr_7327)
         {
            _SafeStr_7327 = true;
            for each(var _loc2_ in _furniDataListeners)
            {
               _loc2_.furniDataReady();
            }
         }
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2301 = _SafeCls_2301(param1);
         _SafeStr_8008 = _loc2_.clubLevel != 0 ? 2 : 0;
         _SafeStr_8599 = _loc2_.securityLevel;
         _SafeStr_8708 = Math.max(_SafeStr_8708,_loc2_.securityLevel);
         _isAmbassador = _loc2_.isAmbassador;
      }
      
      private function onNoobnessLevelEvent(param1:_SafeCls_2080) : void
      {
         _SafeStr_7635 = param1.noobnessLevel;
         if(_SafeStr_7635 != 0)
         {
            context.configuration.setProperty("new.identity","1");
         }
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_1924 = param1 as _SafeCls_1924;
         var _loc3_:_SafeCls_1819 = _loc2_.getParser();
         _SafeStr_4872 = _loc3_.id;
         _name = _loc3_.name;
         _SafeStr_10132 = _loc3_.respectTotal;
         _SafeStr_5477 = _loc3_.respectLeft;
         _SafeStr_7464 = _loc3_.respectReplenishesLeft;
         _SafeStr_8823 = _loc3_.maxRespectPerDay;
         _SafeStr_5665 = _loc3_.petRespectLeft;
         _SafeStr_5551 = _loc3_.figure;
         _SafeStr_4645 = _loc3_.sex;
         _realName = _loc3_.realName;
         _SafeStr_6478 = _loc3_.nameChangeAllowed;
         _accountSafetyLocked = _loc3_.accountSafetyLocked;
         try
         {
            if(context.displayObjectContainer && propertyExists("environment.id"))
            {
               _loc4_ = getProperty("environment.id");
               _loc4_ = _loc4_.replace("pt","br");
               _loc4_ = _loc4_.replace("en","com");
               context.displayObjectContainer.stage.nativeWindow.title = "Habbo " + _loc4_.toUpperCase() + " | " + _name;
            }
         }
         catch(e:Error)
         {
         }
      }
      
      private function onUserChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2316 = param1 as _SafeCls_2316;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.id == -1)
         {
            _SafeStr_5551 = _loc2_.figure;
            _SafeStr_4645 = _loc2_.sex;
         }
      }
      
      private function onFigureUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1758 = param1 as _SafeCls_1758;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_5551 = _loc2_.figure;
         _SafeStr_4645 = _loc2_.gender;
         HabboWebTools.updateFigure(_SafeStr_5551);
      }
      
      private function onNftChatStyles(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2313 = param1 as _SafeCls_2313;
         if(_loc2_ == null)
         {
            return;
         }
         _nftChatStyles = _loc2_.getParser().chatStyleIds;
      }
      
      private function onPurchasableChatStyles(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2023 = param1 as _SafeCls_2023;
         if(_loc2_ == null)
         {
            return;
         }
         _purchasableChatStyles = _loc2_.getParser().chatStyleIds;
      }
      
      private function onPurchasableChatStyleChanged(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_2210 = param1 as _SafeCls_2210;
         if(_loc2_ == null)
         {
            return;
         }
         if(_purchasableChatStyles == null)
         {
            _purchasableChatStyles = new Vector.<int>();
         }
         var _loc3_:int = _loc2_.getParser().styleId;
         if(_loc2_.getParser().added)
         {
            _purchasableChatStyles.push(_loc3_);
         }
         else
         {
            _loc4_ = _purchasableChatStyles.indexOf(_loc3_);
            if(_loc4_ != -1)
            {
               _purchasableChatStyles.removeAt(_loc4_);
            }
         }
         events.dispatchEvent(new SessionDataToWidgetEvent("SDTWE_PURCHASABLE_STYLES_UPDATED"));
      }
      
      private function onUserNameChange(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2306 = param1 as _SafeCls_2306;
         if(_loc2_ == null || _loc2_.getParser() == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1890 = _loc2_.getParser();
         if(_loc3_.webId == _SafeStr_4872)
         {
            _name = _loc3_.newName;
            _SafeStr_6478 = false;
            events.dispatchEvent(new UserNameUpdateEvent(_name));
         }
      }
      
      private function onChangeUserNameResult(param1:_SafeCls_2167) : void
      {
         var _loc3_:String = null;
         var _loc2_:_SafeCls_1868 = param1.getParser();
         if(_loc2_.resultCode == _SafeCls_2167._SafeStr_6694)
         {
            try
            {
               if(context.displayObjectContainer && propertyExists("environment.id"))
               {
                  _loc3_ = getProperty("environment.id");
                  _loc3_ = _loc3_.replace("pt","br");
                  _loc3_ = _loc3_.replace("en","com");
                  context.displayObjectContainer.stage.nativeWindow.title = "Habbo " + _loc3_.toUpperCase() + " | " + _loc2_.name;
               }
            }
            catch(e:Error)
            {
            }
            _SafeStr_6478 = false;
            events.dispatchEvent(new UserNameUpdateEvent(_loc2_.name));
         }
      }
      
      private function onMysteryBoxKeys(param1:_SafeCls_2221) : void
      {
         var _loc2_:_SafeCls_1736 = param1.getParser();
         _mysteryBoxColor = _loc2_.boxColor;
         _mysteryKeyColor = _loc2_.keyColor;
         events.dispatchEvent(new MysteryBoxKeysUpdateEvent(_mysteryBoxColor,_mysteryKeyColor));
      }
      
      private function onInClientLink(param1:_SafeCls_2022) : void
      {
         context.createLinkEvent(param1.link);
      }
      
      private function onAccountPreferences(param1:_SafeCls_2139) : void
      {
         var _loc2_:_SafeCls_1926 = param1.getParser() as _SafeCls_1926;
         _SafeStr_7736 = _loc2_.roomCameraFollowDisabled;
         _SafeStr_5274 = _loc2_.uiFlags;
         events.dispatchEvent(new SessionDataPreferencesEvent(_SafeStr_5274));
      }
      
      private function onEmailStatus(param1:_SafeCls_2315) : void
      {
         var _loc2_:_SafeCls_1994 = param1.getParser() as _SafeCls_1994;
         _SafeStr_9778 = _loc2_.isVerified;
      }
      
      private function onAvailabilityStatus(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2151 = (param1 as _SafeCls_2017).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         _systemOpen = _loc2_.isOpen;
         _SafeStr_10072 = _loc2_.onShutDown;
         if(_SafeStr_9847 && !_SafeStr_7327)
         {
            _SafeStr_7327 = true;
            for each(var _loc3_ in _furniDataListeners)
            {
               _loc3_.furniDataReady();
            }
         }
      }
      
      private function onPetRespectFailed(param1:_SafeCls_1734) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_5665 = _SafeStr_5665 + 1;
      }
      
      private function onAccountSafetyLockStatusChanged(param1:_SafeCls_1995) : void
      {
         var _loc2_:_SafeCls_2001 = param1.getParser();
         _accountSafetyLocked = _loc2_.status == 0;
      }
      
      public function get systemOpen() : Boolean
      {
         return _systemOpen;
      }
      
      public function get systemShutDown() : Boolean
      {
         return _SafeStr_10072;
      }
      
      public function hasSecurity(param1:int) : Boolean
      {
         return _SafeStr_8599 >= param1;
      }
      
      public function get topSecurityLevel() : int
      {
         return _SafeStr_8708;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get hasVip() : Boolean
      {
         return HabboClubLevelEnum.HasVip(_SafeStr_8008);
      }
      
      public function get hasClub() : Boolean
      {
         return HabboClubLevelEnum.HasClub(_SafeStr_8008);
      }
      
      public function get isNoob() : Boolean
      {
         return _SafeStr_7635 != 0;
      }
      
      public function get isRealNoob() : Boolean
      {
         return _SafeStr_7635 == 2;
      }
      
      public function get userId() : int
      {
         return _SafeStr_4872;
      }
      
      public function get userName() : String
      {
         return _name;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _SafeStr_8599 >= 5;
      }
      
      public function get isAmbassador() : Boolean
      {
         return _isAmbassador;
      }
      
      public function get isEmailVerified() : Boolean
      {
         return _SafeStr_9778;
      }
      
      public function setRoomCameraFollowDisabled(param1:Boolean) : void
      {
         _SafeStr_7736 = param1;
      }
      
      public function get isRoomCameraFollowDisabled() : Boolean
      {
         return _SafeStr_7736;
      }
      
      public function setFriendBarState(param1:Boolean) : void
      {
         setUIFlag(1,param1);
      }
      
      public function setRoomToolsState(param1:Boolean) : void
      {
         setUIFlag(2,param1);
      }
      
      public function get uiFlags() : int
      {
         return _SafeStr_5274;
      }
      
      private function setUIFlag(param1:int, param2:Boolean) : void
      {
         if(param2)
         {
            if(_SafeStr_5274 & param1)
            {
               return;
            }
            _SafeStr_5274 |= param1;
         }
         else
         {
            if(!(_SafeStr_5274 & param1))
            {
               return;
            }
            _SafeStr_5274 &= ~param1;
         }
         _communication.connection.send(new _SafeCls_2090(_SafeStr_5274));
      }
      
      public function getBadgeImage(param1:String) : BitmapData
      {
         return _SafeStr_5321.getBadgeImage(param1);
      }
      
      public function getBadgeSmallImage(param1:String) : BitmapData
      {
         return _SafeStr_5321.getSmallBadgeImage(param1);
      }
      
      public function getBadgeImageAssetName(param1:String) : String
      {
         return _SafeStr_5321.getBadgeImageAssetName(param1);
      }
      
      public function getBadgeImageSmallAssetName(param1:String) : String
      {
         return _SafeStr_5321.getSmallScaleBadgeAssetName(param1);
      }
      
      public function requestBadgeImage(param1:String) : BitmapData
      {
         return _SafeStr_5321.getBadgeImage(param1,"normal_badge",false);
      }
      
      public function getBadgeImageWithInfo(param1:String) : BadgeInfo
      {
         return _SafeStr_5321.getBadgeImageWithInfo(param1);
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
      
      public function getGroupBadgeId(param1:int) : String
      {
         return _SafeStr_8878.getBadgeId(param1);
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getGroupBadgeImage(param1:String) : BitmapData
      {
         return _SafeStr_5321.getBadgeImage(param1,"group_badge");
      }
      
      public function getGroupBadgeSmallImage(param1:String) : BitmapData
      {
         return _SafeStr_5321.getSmallBadgeImage(param1,"group_badge");
      }
      
      public function getGroupBadgeAssetName(param1:String) : String
      {
         return _SafeStr_5321.getBadgeImageAssetName(param1,"group_badge");
      }
      
      public function getGroupBadgeSmallAssetName(param1:String) : String
      {
         return _SafeStr_5321.getSmallScaleBadgeAssetName(param1,"group_badge");
      }
      
      public function getFurniIconImage(param1:Boolean, param2:int, param3:String) : BitmapData
      {
         return _SafeStr_7936.getFurniIconImage(param1,param2,param3);
      }
      
      public function getFurniIconImageAssetName(param1:Boolean, param2:int, param3:String) : String
      {
         return _SafeStr_7936.getFurniIconImageAssetName(param1,param2,param3);
      }
      
      public function isAccountSafetyLocked() : Boolean
      {
         return _accountSafetyLocked;
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function isIgnored(param1:int) : Boolean
      {
         return _SafeStr_7177.isIgnored(param1);
      }
      
      public function ignoreUser(param1:int) : void
      {
         _SafeStr_7177.ignoreUser(param1);
      }
      
      public function unignoreUser(param1:int) : void
      {
         _SafeStr_7177.unignoreUser(param1);
      }
      
      public function isBlocked(param1:int) : Boolean
      {
         return _SafeStr_5770.isBlocked(param1);
      }
      
      public function blockUser(param1:int) : void
      {
         _SafeStr_5770.blockUser(param1);
      }
      
      public function unblockUser(param1:int) : void
      {
         _SafeStr_5770.unblockUser(param1);
      }
      
      public function get respectLeft() : int
      {
         return _SafeStr_5477;
      }
      
      public function get respectReplenishesLeft() : int
      {
         return _SafeStr_7464;
      }
      
      public function get petRespectLeft() : int
      {
         return _SafeStr_5665;
      }
      
      public function giveRespect(param1:int) : void
      {
         if(param1 >= 0 && _SafeStr_5477 > 0)
         {
            send(new _SafeCls_1969(param1));
            _SafeStr_5477 -= 1;
         }
      }
      
      public function replenishRespect() : void
      {
         send(new _SafeCls_1865());
         _SafeStr_7464 -= 1;
         _SafeStr_5477 = _SafeStr_8823;
      }
      
      public function giveRespectFailed() : void
      {
         _SafeStr_5477 += 1;
      }
      
      public function getCreditVaultStatus() : void
      {
         send(new _SafeCls_1866());
      }
      
      public function getIncomeRewardStatus() : void
      {
         send(new _SafeCls_1834());
      }
      
      public function withdrawCreditVault() : void
      {
         send(new _SafeCls_1978());
      }
      
      public function claimReward(param1:int) : void
      {
         send(new _SafeCls_2320(param1));
      }
      
      public function givePetRespect(param1:int) : void
      {
         if(param1 >= 0 && _SafeStr_5665 > 0)
         {
            send(new _SafeCls_1909(param1));
            _SafeStr_5665 -= 1;
         }
      }
      
      public function getProductData(param1:String) : _SafeCls_1908
      {
         if(!_SafeStr_7748)
         {
            loadProductData();
         }
         return _SafeStr_4946[param1];
      }
      
      public function getFloorItemData(param1:int) : _SafeCls_2302
      {
         if(_floorItems == null)
         {
            return null;
         }
         return _floorItems.getValue(param1.toString());
      }
      
      public function getFloorItemsDataByCategory(param1:int) : Array
      {
         var _loc2_:Array = [];
         if(_floorItems != null)
         {
            for each(var _loc3_ in _floorItems)
            {
               if(_loc3_.category == param1)
               {
                  _loc2_.push(_loc3_);
               }
            }
         }
         return _loc2_;
      }
      
      public function getWallItemData(param1:int) : _SafeCls_2302
      {
         if(_wallItems == null)
         {
            return null;
         }
         return _wallItems.getValue(param1.toString());
      }
      
      public function getFloorItemDataByName(param1:String, param2:int = 0) : _SafeCls_2302
      {
         var _loc3_:int = 0;
         if(_SafeStr_5519 == null)
         {
            return null;
         }
         var _loc4_:Array = _SafeStr_5519.getValue(param1);
         if(_loc4_ != null && param2 <= _loc4_.length - 1)
         {
            _loc3_ = int(_loc4_[param2]);
            return getFloorItemData(_loc3_);
         }
         return null;
      }
      
      public function getWallItemDataByName(param1:String, param2:int = 0) : _SafeCls_2302
      {
         var _loc3_:int = 0;
         if(_SafeStr_5511 == null)
         {
            return null;
         }
         var _loc4_:Array = _SafeStr_5511.getValue(param1);
         if(_loc4_ != null && param2 <= _loc4_.length - 1)
         {
            _loc3_ = int(_loc4_[param2]);
            return getWallItemData(_loc3_);
         }
         return null;
      }
      
      public function getAllFloorItemDatas() : Array
      {
         if(_floorItems == null)
         {
            return [];
         }
         return _floorItems.getValues();
      }
      
      public function getAllWallItemDatas() : Array
      {
         if(_wallItems == null)
         {
            return [];
         }
         return _wallItems.getValues();
      }
      
      public function openHabboHomePage(param1:int, param2:String) : void
      {
         var _loc3_:String = null;
         if(propertyExists("link.format.userpage"))
         {
            _loc3_ = getProperty("link.format.userpage");
            _loc3_ = _loc3_.replace("%ID%",String(param1));
            _loc3_ = _loc3_.replace("%username%",param2);
            try
            {
               HabboWebTools.navigateToURL(_loc3_,"habboMain");
            }
            catch(e:Error)
            {
               _SafeCls_51.log("Error occurred!");
            }
         }
      }
      
      public function pickAllFurniture(param1:int) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.pick_all}",0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(":pickall");
               }
            });
         }
      }
      
      public function resetScores(param1:int) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.resetscores}",0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(":resetscores");
               }
            });
         }
      }
      
      public function ejectAllFurniture(param1:int, param2:String) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         var message:String = param2;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.eject_all}",0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(message);
               }
            });
         }
      }
      
      public function ejectPets(param1:int) : void
      {
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         var _loc2_:IRoomSession = _roomSessionManager.getSession(param1);
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.isRoomOwner || isAnyRoomController)
         {
            sendSpecialCommandMessage(":ejectpets");
         }
      }
      
      public function pickAllBuilderFurniture(param1:int) : void
      {
         var session:IRoomSession;
         var roomId:int = param1;
         if(_roomSessionManager == null || _windowManager == null)
         {
            return;
         }
         session = _roomSessionManager.getSession(roomId);
         if(session == null)
         {
            return;
         }
         if(session.isRoomOwner || isAnyRoomController || session.roomControllerLevel >= 1)
         {
            _windowManager.confirm("${generic.alert.title}","${room.confirm.pick_all_bc}",0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  sendSpecialCommandMessage(":pickallbc");
               }
            });
         }
      }
      
      public function loadProductData(param1:_SafeCls_80 = null) : Boolean
      {
         if(_SafeStr_7748)
         {
            return true;
         }
         if(param1 && _productDataListeners.indexOf(param1) == -1)
         {
            _productDataListeners.push(param1);
         }
         return false;
      }
      
      public function addProductsReadyEventListener(param1:_SafeCls_80) : void
      {
         if(_SafeStr_7748)
         {
            param1.productDataReady();
            return;
         }
         if(param1 && _productDataListeners.indexOf(param1) == -1)
         {
            _productDataListeners.push(param1);
         }
      }
      
      private function onProductsReady(param1:Event) : void
      {
         _SafeStr_5248.removeEventListener("PDP_product_data_ready",onProductsReady);
         _SafeStr_7748 = true;
         for each(var _loc2_ in _productDataListeners)
         {
            if(_loc2_ != null && !_loc2_.disposed)
            {
               _loc2_.productDataReady();
            }
         }
         _productDataListeners = [];
      }
      
      private function onRoomReady(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2030 = param1 as _SafeCls_2030;
         if(_loc3_ == null || _loc3_.getParser() == null || param1.connection == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1743 = _loc3_.getParser();
         HabboWebTools.roomVisited(_loc2_.roomId);
      }
      
      public function sendSpecialCommandMessage(param1:String) : void
      {
         send(new _SafeCls_2239(param1));
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function set newFurniDataHash(param1:String) : void
      {
         _newFurniDataHash = param1;
      }
      
      public function refreshFurniData() : void
      {
         _floorItems = new _SafeCls_481();
         _wallItems = new _SafeCls_481();
         _SafeStr_5519 = new _SafeCls_481();
         _SafeStr_5511 = new _SafeCls_481();
         initFurnitureData(false);
      }
      
      public function removeFurniDataListener(param1:_SafeCls_81) : void
      {
         if(!_furniDataListeners)
         {
            return;
         }
         var _loc2_:int = _furniDataListeners.indexOf(param1);
         if(_loc2_ > -1)
         {
            _furniDataListeners.splice(_loc2_,1);
         }
      }
      
      public function getFurniData(param1:_SafeCls_81) : Vector.<_SafeCls_2302>
      {
         if(_floorItems == null || _floorItems.length == 0)
         {
            if(_furniDataListeners.indexOf(param1) == -1)
            {
               _furniDataListeners.push(param1);
            }
            return null;
         }
         return Vector.<_SafeCls_2302>(_floorItems.getValues().concat(_wallItems.getValues()));
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_1728
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_1728 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1);
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get nameChangeAllowed() : Boolean
      {
         return _SafeStr_6478;
      }
      
      public function get perksReady() : Boolean
      {
         return _SafeStr_5837 != null && _SafeStr_5837.isReady;
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         return _SafeStr_5837.isPerkAllowed(param1);
      }
      
      public function getPerkErrorMessage(param1:String) : String
      {
         return _SafeStr_5837.getPerkErrorMessage(param1);
      }
      
      public function get currentTalentTrack() : String
      {
         return getBoolean("talent.track.citizenship.enabled") && !isPerkAllowed("CITIZEN") ? "citizenship" : "helper";
      }
      
      public function get mysteryBoxColor() : String
      {
         return _mysteryBoxColor;
      }
      
      public function get mysteryKeyColor() : String
      {
         return _mysteryKeyColor;
      }
      
      public function hasNftChatStyle(param1:int) : Boolean
      {
         return _nftChatStyles != null && _nftChatStyles.indexOf(param1) != -1;
      }
      
      public function hasPurchasableChatStyle(param1:int) : Boolean
      {
         return _purchasableChatStyles != null && _purchasableChatStyles.indexOf(param1) != -1;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return _notifications;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_80 = "_-w1Z"
 * @identifier _SafeCls_81 = "_-Zn"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1734 = "_-K1i"
 * @identifier _SafeCls_1736 = "_-P2d"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1743 = "_-ra"
 * @identifier _SafeCls_1758 = "_-V2B"
 * @identifier _SafeCls_1780 = "_-Y2V"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1834 = "_-D1Y"
 * @identifier _SafeCls_1848 = "_-3c"
 * @identifier _SafeCls_1865 = "_-TD"
 * @identifier _SafeCls_1866 = "_-K23"
 * @identifier _SafeCls_1868 = "_-J1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1890 = "_-D2w"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_1909 = "_-V9"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1926 = "_-Wi"
 * @identifier _SafeCls_1969 = "_-B2U"
 * @identifier _SafeCls_1978 = "_-N1v"
 * @identifier _SafeCls_1994 = "_-o1M"
 * @identifier _SafeCls_1995 = "_-X2P"
 * @identifier _SafeCls_2001 = "_-dc"
 * @identifier _SafeCls_2017 = "_-1x"
 * @identifier _SafeCls_2022 = "_-X2k"
 * @identifier _SafeCls_2023 = "_-Dc"
 * @identifier _SafeCls_2030 = "_-rZ"
 * @identifier _SafeCls_2080 = "_-02U"
 * @identifier _SafeCls_2090 = "_-a25"
 * @identifier _SafeCls_2139 = "_-L1L"
 * @identifier _SafeCls_2151 = "_-52R"
 * @identifier _SafeCls_2167 = "_-R2Q"
 * @identifier _SafeCls_2210 = "_-Zs"
 * @identifier _SafeCls_2221 = "_-G2i"
 * @identifier _SafeCls_2239 = "_-vz"
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2306 = "_-V2V"
 * @identifier _SafeCls_2313 = "_-R2u"
 * @identifier _SafeCls_2315 = "_-11F"
 * @identifier _SafeCls_2316 = "_-92"
 * @identifier _SafeCls_2320 = "_-41z"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafePkg_1737 = "_-82O"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1781 = "_-A2I"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1835 = "_-zG"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_1910 = "_-s1N"
 * @identifier _SafePkg_1927 = "_-w1C"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_2018 = "_-I1B"
 * @identifier _SafePkg_2024 = "_-B2d"
 * @identifier _SafePkg_2091 = "_-M1e"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2140 = "_-G1B"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafePkg_2222 = "_-21q"
 * @identifier _SafePkg_2240 = "_-Q29"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4921 = "_-l1a"
 * @identifier _SafeStr_4946 = "_-f1H"
 * @identifier _SafeStr_5248 = "_-D2m"
 * @identifier _SafeStr_5274 = "_-i1g"
 * @identifier _SafeStr_5321 = "_-328"
 * @identifier _SafeStr_5477 = "_-7B"
 * @identifier _SafeStr_5511 = "_-71U"
 * @identifier _SafeStr_5519 = "_-125"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5665 = "_-a2E"
 * @identifier _SafeStr_5770 = "_-T1v"
 * @identifier _SafeStr_5781 = "_-jG"
 * @identifier _SafeStr_5837 = "_-SE"
 * @identifier _SafeStr_6478 = "_-Ok"
 * @identifier _SafeStr_6694 = "_-J1p"
 * @identifier _SafeStr_7177 = "_-q1d"
 * @identifier _SafeStr_7327 = "_-q10"
 * @identifier _SafeStr_7464 = "_-zq"
 * @identifier _SafeStr_7635 = "_-lx"
 * @identifier _SafeStr_7736 = "_-fG"
 * @identifier _SafeStr_7748 = "_-22R"
 * @identifier _SafeStr_7936 = "_-g8"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8599 = "_-G22"
 * @identifier _SafeStr_8708 = "_-32E"
 * @identifier _SafeStr_8823 = "_-Q16"
 * @identifier _SafeStr_8878 = "_-A2q"
 * @identifier _SafeStr_9614 = "_-61T"
 * @identifier _SafeStr_9778 = "_-I1w"
 * @identifier _SafeStr_9847 = "_-N4"
 * @identifier _SafeStr_10072 = "_-B2j"
 * @identifier _SafeStr_10132 = "_-C7"
 */
