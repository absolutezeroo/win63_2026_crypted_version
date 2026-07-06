package com.sulake.habbo.catalog.collectibles
{
   import _SafePkg_2127._SafeCls_3018;
   import _SafePkg_2127._SafeCls_2747;
   import _SafePkg_1741._SafeCls_2861;
   import _SafePkg_1741._SafeCls_3200;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.collectibles.tabs.CollectionsTab;
   import com.sulake.habbo.catalog.collectibles.tabs.MintInventoryListTab;
   import com.sulake.habbo.catalog.collectibles.tabs.RewardClaimsTab;
   import com.sulake.habbo.catalog.collectibles.tabs.ShopTab;
   import com.sulake.habbo.catalog.collectibles.tabs.TransferNftsTab;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4305;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4027;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class CollectiblesView implements _SafeCls_47
   {
      
      private static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      public static const STARDUST_WALLET_DISPLAY_NAME:String = "Collector Wallet";
      
      private static const TAB_COLLECTIONS:String = "top_view_collections_button";
      
      private static const TAB_MINT:String = "top_view_minting_button";
      
      private static const TAB_INFO:String = "top_view_info_button";
      
      private static const TAB_TRANSFER:String = "top_view_transfer_button";
      
      private static const TAB_SHOP:String = "top_view_shop_button";
      
      private static const TAB_REWARDS:String = "top_view_rewards_button";
      
      private static const TAB_COLLECTOR_PROFILE:String = "top_view_profile_button";
      
      private static const TAB_LEVELS:String = "top_view_levels_button";
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4593:CollectiblesController;
      
      private var _window:_SafeCls_1828;
      
      private var _currentTab:String = "top_view_rewards_button";
      
      private var _SafeStr_5278:MintInventoryListTab;
      
      private var _SafeStr_4908:CollectionsTab;
      
      private var _SafeStr_5031:TransferNftsTab;
      
      private var _SafeStr_7373:ShopTab;
      
      private var _SafeStr_6174:RewardClaimsTab;
      
      private var _SafeStr_7673:Boolean = false;
      
      private var _walletAddresses:Array = null;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6459:String;
      
      private var _SafeStr_8687:String;
      
      public function CollectiblesView(param1:CollectiblesController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = param2.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("collectible_view_xml").content),1) as _SafeCls_1828;
         _window.findChildByName("top_view_profile_button").procedure = onTab;
         _window.findChildByName("top_view_collections_button").procedure = onTab;
         _window.findChildByName("top_view_levels_button").procedure = onTab;
         _window.findChildByName("top_view_minting_button").procedure = onTab;
         _window.findChildByName("top_view_info_button").procedure = onTab;
         _window.findChildByName("top_view_transfer_button").procedure = onTab;
         _window.findChildByName("top_view_shop_button").procedure = onTab;
         _window.findChildByName("top_view_rewards_button").procedure = onTab;
         _window.findChildByName("top_view_collections_button").caption = "${collectibles.collections.title}";
         _window.findChildByName("top_view_shop_button").caption = "${collectibles.shop.title}";
         _window.findChildByName("top_view_minting_button").caption = "${shop.minting.title}";
         _window.findChildByName("top_view_transfer_button").caption = "${collectibles.transfer}";
         _window.findChildByName("top_view_info_button").caption = "${collectibles.info.title}";
         _window.findChildByName("top_view_rewards_button").caption = "${collectibles.claim.title}";
         addMessageEvents();
         refresh();
         requestWalletAddresses();
         var _loc6_:Boolean = param1.context.configuration.getBoolean("nft.minting.enabled");
         _window.findChildByName("top_view_minting_button").visible = _loc6_;
         var _loc3_:Boolean = param1.context.configuration.getBoolean("collectibles.transfer.enabled");
         _window.findChildByName("top_view_transfer_button").visible = _loc3_;
         var _loc4_:Boolean = param1.context.configuration.getBoolean("nft.shop.enabled");
         _window.findChildByName("top_view_shop_button").visible = _loc4_;
         levelTitle.caption = param1.localizationManager.getLocalization("collectibles.level").toUpperCase();
         centerTabLayout();
         initWidgets();
         var _loc5_:_SafeCls_1728 = _window.findChildByName("header_button_close");
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onWindowClose);
         }
         infoLink.addEventListener("WE_LINK",onClickHtmlLink);
         infoLink.initializeLinkStyle();
         transferLink.addEventListener("WE_LINK",onClickHtmlLink);
         transferLink.initializeLinkStyle();
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideWindow();
      }
      
      private function hideWindow() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function showWindow() : void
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
      
      private function centerTabLayout() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_1728 = null;
         var _loc4_:ISelectorListWindow = ITabContextWindow(_window.findChildByName("top_view_select_tab_context")).selector;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.numSelectables)
         {
            _loc1_ = _loc4_.getSelectableAt(_loc3_);
            if(_loc1_.visible)
            {
               _loc2_ += _loc1_.width;
            }
            else
            {
               _loc1_.width = 0;
            }
            _loc3_++;
         }
         _loc4_.x = _window.width / 2 - _loc2_ / 2;
         window.findChildByName("tab_bg").visible = _loc2_ > 350;
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_4593)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_3018(onCollectableWalletAddressMessage));
         _messageEvents.push(new _SafeCls_2747(onCollectionsScoreMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4593.addMessageEvent(_loc1_);
         }
      }
      
      public function updateBalances(param1:_SafeCls_2006) : void
      {
         if(!_window)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _window.findChildByName("emerald_currency_value");
         if(_loc2_)
         {
            _loc2_.caption = "" + param1.emeraldBalance;
         }
         var _loc3_:_SafeCls_1728 = _window.findChildByName("silver_currency_value");
         if(_loc3_)
         {
            _loc3_.caption = "" + param1.silverBalance;
         }
         if(_SafeStr_5031)
         {
            _SafeStr_5031.onSilverBalanceUpdated();
         }
      }
      
      private function onCollectionsScoreMessage(param1:_SafeCls_2747) : void
      {
         var _loc3_:* = 0;
         var _loc2_:_SafeCls_4027 = param1.getParser();
         levelValue.caption = String(_loc2_.level);
         scoreValue.caption = String(_loc2_.score);
         hiscoreValue.caption = String(_loc2_.highestScore);
         var _loc4_:int;
         switch(_loc4_ = Math.max(0,(_loc2_.level - 1) / 5))
         {
            case 0:
               _loc3_ = 8162450;
               break;
            case 1:
               _loc3_ = 2529547;
               break;
            case 2:
               _loc3_ = 32234;
               break;
            case 3:
               _loc3_ = 13828339;
               break;
            default:
               _loc3_ = 15571457;
         }
         collectorLevelBg.color = _loc3_;
         collectorLevelBg2.color = _loc3_;
      }
      
      private function onCollectableWalletAddressMessage(param1:_SafeCls_3018) : void
      {
         _SafeStr_7673 = false;
         var _loc2_:_SafeCls_4305 = param1.getParser();
         _walletAddresses = _loc2_.walletAddresses;
         _SafeStr_8687 = _loc2_.stardustWalletAddress;
         if(_SafeStr_4908)
         {
            _SafeStr_4908.onWalletsAddressesUpdated(_walletAddresses);
         }
         if(_SafeStr_5031)
         {
            _SafeStr_5031.onWalletsAddressesUpdated(nonStardustWallets);
         }
         if(_SafeStr_6174)
         {
            _SafeStr_6174.onWalletsAddressesUpdated(_walletAddresses);
         }
         setActiveWalletIndex(0);
      }
      
      public function get nonStardustWallets() : Array
      {
         if(_walletAddresses == null)
         {
            return null;
         }
         var _loc2_:Array = [];
         for each(var _loc1_ in _walletAddresses)
         {
            if(_loc1_ != _SafeStr_8687)
            {
               _loc2_.push(_loc1_);
            }
         }
         return _loc2_;
      }
      
      public function walletsLoaded() : Boolean
      {
         return _walletAddresses != null;
      }
      
      public function setActiveWalletIndex(param1:int) : void
      {
         if(_walletAddresses.length > 0 && (param1 < 0 || param1 >= _walletAddresses.length || _walletAddresses[param1] == _SafeStr_6459))
         {
            return;
         }
         _SafeStr_6459 = _walletAddresses.length > 0 ? _walletAddresses[param1] : null;
         if(_SafeStr_4908)
         {
            _SafeStr_4908.activeWallet = _SafeStr_6459;
         }
         if(_SafeStr_5278)
         {
            _SafeStr_5278.activeWallet = _SafeStr_6459;
         }
         if(_SafeStr_6459 != null)
         {
            _SafeStr_4593.send(new _SafeCls_2861(_SafeStr_6459));
         }
      }
      
      private function requestWalletAddresses() : void
      {
         if(_SafeStr_7673)
         {
            return;
         }
         _SafeStr_7673 = true;
         _SafeStr_4593.send(new _SafeCls_3200());
      }
      
      public function get walletAddresses() : Array
      {
         return _walletAddresses;
      }
      
      private function refresh() : void
      {
         var _loc1_:ITabContextWindow = ITabContextWindow(_window.findChildByName("top_view_select_tab_context"));
         _loc1_.selector.setSelected(ISelectableWindow(_window.findChildByName(_currentTab)));
         hideAllTabContainers();
         switch(_currentTab)
         {
            case "top_view_profile_button":
               _window.findChildByName("collectorProfileContainer").visible = true;
               break;
            case "top_view_collections_button":
               _window.findChildByName("collectionsContainer").visible = true;
               if(!_SafeStr_4908)
               {
                  _SafeStr_4908 = new CollectionsTab(this,_SafeStr_4593);
               }
               break;
            case "top_view_levels_button":
               _window.findChildByName("levelsContainer").visible = true;
               break;
            case "top_view_minting_button":
               _window.findChildByName("mintingContainer").visible = true;
               if(!_SafeStr_5278)
               {
                  _SafeStr_5278 = new MintInventoryListTab(this,_SafeStr_4593);
               }
               break;
            case "top_view_transfer_button":
               _window.findChildByName("transferContainer").visible = true;
               if(!_SafeStr_5031)
               {
                  _SafeStr_5031 = new TransferNftsTab(this,_SafeStr_4593);
               }
               break;
            case "top_view_info_button":
               _window.findChildByName("infoContainer").visible = true;
               break;
            case "top_view_shop_button":
               _window.findChildByName("shopContainer").visible = true;
               if(!_SafeStr_7373)
               {
                  _SafeStr_7373 = new ShopTab(this,_SafeStr_4593);
               }
               break;
            case "top_view_rewards_button":
               _window.findChildByName("rewardsContainer").visible = true;
               if(!_SafeStr_6174)
               {
                  _SafeStr_6174 = new RewardClaimsTab(this,_SafeStr_4593);
               }
         }
      }
      
      private function initWidgets() : void
      {
         if(!_SafeStr_4908)
         {
            _SafeStr_4908 = new CollectionsTab(this,_SafeStr_4593);
         }
         if(!_SafeStr_5278)
         {
            _SafeStr_5278 = new MintInventoryListTab(this,_SafeStr_4593);
         }
         if(!_SafeStr_5031)
         {
            _SafeStr_5031 = new TransferNftsTab(this,_SafeStr_4593);
         }
         if(!_SafeStr_7373)
         {
            _SafeStr_7373 = new ShopTab(this,_SafeStr_4593);
         }
         if(!_SafeStr_6174)
         {
            _SafeStr_6174 = new RewardClaimsTab(this,_SafeStr_4593);
         }
      }
      
      public function get activeWallet() : String
      {
         return _SafeStr_6459;
      }
      
      private function hideAllTabContainers() : void
      {
         _window.findChildByName("collectorProfileContainer").visible = false;
         _window.findChildByName("collectionsContainer").visible = false;
         _window.findChildByName("levelsContainer").visible = false;
         _window.findChildByName("mintingContainer").visible = false;
         _window.findChildByName("transferContainer").visible = false;
         _window.findChildByName("infoContainer").visible = false;
         _window.findChildByName("shopContainer").visible = false;
         _window.findChildByName("rewardsContainer").visible = false;
      }
      
      private function onTab(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _currentTab = param2.name;
         refresh();
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function onClickHtmlLink(param1:_SafeCls_1884) : void
      {
         var _loc2_:WindowLinkEvent = param1 as WindowLinkEvent;
         if(_loc2_ != null)
         {
            HabboWebTools.openWebPageAndMinimizeClient(_loc2_.link);
         }
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_4593 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4593.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function get stardustWallet() : String
      {
         return _SafeStr_8687;
      }
      
      public function dispose() : void
      {
         removeMessageEvents();
         if(_SafeStr_4908)
         {
            _SafeStr_4908.dispose();
            _SafeStr_4908 = null;
         }
         if(_SafeStr_5278)
         {
            _SafeStr_5278.dispose();
            _SafeStr_5278 = null;
         }
         if(_SafeStr_5031)
         {
            _SafeStr_5031.dispose();
            _SafeStr_5031 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get mintInventoryListWidget() : MintInventoryListTab
      {
         return _SafeStr_5278;
      }
      
      public function get transferWidget() : TransferNftsTab
      {
         return _SafeStr_5031;
      }
      
      public function get collectionsWidget() : CollectionsTab
      {
         return _SafeStr_4908;
      }
      
      private function get scoreValue() : ITextWindow
      {
         return _window.findChildByName("current_score_value") as ITextWindow;
      }
      
      private function get hiscoreValue() : ITextWindow
      {
         return _window.findChildByName("current_hiscore_value") as ITextWindow;
      }
      
      private function get levelValue() : ITextWindow
      {
         return _window.findChildByName("collector_level") as ITextWindow;
      }
      
      private function get levelTitle() : ITextWindow
      {
         return _window.findChildByName("level_title") as ITextWindow;
      }
      
      private function get collectorLevelBg() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("collector_level_bg") as IStaticBitmapWrapperWindow;
      }
      
      private function get collectorLevelBg2() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("collector_level_bg2") as IStaticBitmapWrapperWindow;
      }
      
      private function get infoLink() : _SafeCls_2117
      {
         return _window.findChildByName("info_desc") as _SafeCls_2117;
      }
      
      private function get transferLink() : _SafeCls_2117
      {
         return _window.findChildByName("transfer_desc") as _SafeCls_2117;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2747 = "_-O29"
 * @identifier _SafeCls_2861 = "_-XT"
 * @identifier _SafeCls_3018 = "_-61v"
 * @identifier _SafeCls_3200 = "_-l1l"
 * @identifier _SafeCls_4027 = "_-x1V"
 * @identifier _SafeCls_4305 = "_-N2u"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4908 = "_-Lz"
 * @identifier _SafeStr_5031 = "_-01W"
 * @identifier _SafeStr_5278 = "_-H2a"
 * @identifier _SafeStr_6174 = "_-m8"
 * @identifier _SafeStr_6459 = "_-W1t"
 * @identifier _SafeStr_7373 = "_-51O"
 * @identifier _SafeStr_7673 = "_-Y1g"
 * @identifier _SafeStr_8687 = "_-7r"
 */
