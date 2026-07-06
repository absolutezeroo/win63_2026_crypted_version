package com.sulake.habbo.roomevents.wired_menu
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuTabConfig;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuTabConfigs;
   import com.sulake.habbo.roomevents.wired_menu.tabs._SafeCls_2512;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.utils.Dictionary;
   
   public class WiredMenuView implements _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4593:WiredMenuController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_9480:WiredMenuTabConfigs;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_5431:Dictionary;
      
      private var _SafeStr_5375:String = null;
      
      private var _SafeStr_5622:Boolean = false;
      
      public function WiredMenuView(param1:WiredMenuController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _SafeStr_9480 = new WiredMenuTabConfigs(param1);
         _window = param2.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("wired_menu_view_xml").content),1) as _SafeCls_1828;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         discordRegion.addEventListener("WME_CLICK",onClickDiscord);
      }
      
      public function initialize() : void
      {
         initializeTabs();
      }
      
      public function show() : void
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
         if(!_SafeStr_5622)
         {
            activeTab.startViewing();
            _SafeStr_5622 = true;
         }
         _window.activate();
      }
      
      public function isShowing() : Boolean
      {
         return _windowManager != null && _window != null && _window.parent != null;
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
            if(_SafeStr_5622)
            {
               activeTab.stopViewing();
               _SafeStr_5622 = false;
            }
         }
      }
      
      private function initializeTabs() : void
      {
         var _loc2_:ITabButtonWindow = null;
         _SafeStr_5431 = new Dictionary();
         var _loc1_:WiredMenuTabConfig = null;
         for each(var _loc3_ in tabConfigs)
         {
            if(_loc3_.isCreateImmediately)
            {
               getOrCreateTab(_loc3_.id);
            }
            if(_loc1_ == null && _loc3_.isEnabled)
            {
               _loc1_ = _loc3_;
            }
            _loc2_ = _window.findChildByName(_loc3_.tabButtonName) as ITabButtonWindow;
            _loc2_.addEventListener("WE_SELECTED",onTabSelected);
            _window.findChildByName(_loc3_.containerName).visible = false;
         }
         selectTab(_loc1_.id);
         alignTabs();
      }
      
      public function selectTab(param1:String) : void
      {
         var _loc2_:WiredMenuTabConfig = getTabConfigById(param1);
         if(_loc2_ == null || !_loc2_.isEnabled)
         {
            return;
         }
         tabContext.selector.setSelected(ISelectableWindow(_window.findChildByName(_loc2_.tabButtonName)));
      }
      
      private function alignTabs() : void
      {
         var _loc2_:int = 0;
         var _loc3_:ITabButtonWindow = null;
         var _loc4_:WiredMenuTabConfig = null;
         var _loc1_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < tabContext.numTabItems)
         {
            _loc3_ = tabContext.getTabItemAt(_loc2_);
            _loc4_ = getTabConfigByTabName(_loc3_.name);
            if(_loc4_.isEnabled)
            {
               _loc1_ += 1;
            }
            else
            {
               _loc3_.visible = false;
               _loc3_.width = 0;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < tabContext.numTabItems)
         {
            _loc3_ = tabContext.getTabItemAt(_loc2_);
            if(_loc3_.visible)
            {
               _loc3_.width = _loc3_.parent.width / _loc1_;
            }
            _loc2_++;
         }
      }
      
      private function onTabSelected(param1:_SafeCls_1884) : void
      {
         var _loc2_:String = null;
         var _loc4_:_SafeCls_1728 = param1.target;
         for each(var _loc3_ in tabConfigs)
         {
            if(_loc3_.tabButtonName == _loc4_.name)
            {
               _loc2_ = _loc3_.id;
               break;
            }
         }
         setActiveTab(_loc2_);
      }
      
      private function setActiveTab(param1:String) : void
      {
         var _loc2_:_SafeCls_2512 = null;
         var _loc5_:WiredMenuTabConfig = null;
         var _loc4_:WiredMenuTabConfig = getTabConfigById(param1);
         if(_loc4_.id == _SafeStr_5375)
         {
            return;
         }
         if(_SafeStr_5375 != null)
         {
            _loc2_ = getTabById(_SafeStr_5375);
            _loc5_ = getTabConfigById(_SafeStr_5375);
            if(_SafeStr_5622)
            {
               _loc2_.stopViewing();
            }
            _loc2_.setTabInactive();
            if(!_loc5_.isReusable)
            {
               _loc2_.dispose();
               delete _SafeStr_5431[_SafeStr_5375];
            }
            _window.findChildByName(_loc5_.containerName).visible = false;
         }
         _SafeStr_5375 = param1;
         var _loc3_:_SafeCls_2512 = getOrCreateTab(param1);
         _window.findChildByName(_loc4_.containerName).visible = true;
         _loc3_.setTabActive();
         if(_SafeStr_5622)
         {
            _loc3_.startViewing();
         }
         headerTitle.text = _SafeStr_4593.localizationManager.getLocalization(_loc4_.titleLocalizationKey,_loc4_.id);
      }
      
      internal function permissionsUpdated() : void
      {
         for each(var _loc1_ in _SafeStr_5431)
         {
            _loc1_.permissionsUpdated();
         }
      }
      
      private function get tabConfigs() : Vector.<WiredMenuTabConfig>
      {
         return _SafeStr_9480.menuTabs;
      }
      
      private function getTabConfigById(param1:String) : WiredMenuTabConfig
      {
         for each(var _loc2_ in tabConfigs)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getTabConfigByTabName(param1:String) : WiredMenuTabConfig
      {
         for each(var _loc2_ in tabConfigs)
         {
            if(_loc2_.tabButtonName == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getTabById(param1:String) : _SafeCls_2512
      {
         return _SafeStr_5431[param1];
      }
      
      public function get activeTab() : _SafeCls_2512
      {
         return getTabById(_SafeStr_5375);
      }
      
      public function get activeTabId() : String
      {
         return _SafeStr_5375;
      }
      
      private function getOrCreateTab(param1:String) : _SafeCls_2512
      {
         var _loc3_:WiredMenuTabConfig = getTabConfigById(param1);
         var _loc2_:_SafeCls_2512 = _SafeStr_5431[param1];
         if(_loc2_ == null)
         {
            _loc2_ = _loc3_.createTab(_SafeStr_4593,_window.findChildByName(_loc3_.containerName) as _SafeCls_1828);
            _SafeStr_5431[param1] = _loc2_;
         }
         return _loc2_;
      }
      
      private function onClickDiscord(param1:WindowMouseEvent) : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_4593.getProperty("wired.discord.link"));
      }
      
      public function dispose() : void
      {
         var _loc1_:_SafeCls_2512 = null;
         var _loc2_:ITabButtonWindow = null;
         if(_SafeStr_5769)
         {
            return;
         }
         hide();
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         for each(var _loc3_ in tabConfigs)
         {
            _loc1_ = getTabById(_loc3_.id);
            if(_loc1_ != null)
            {
               if(_loc3_.id == _SafeStr_5375)
               {
                  if(_SafeStr_5622)
                  {
                     _loc1_.stopViewing();
                  }
                  _loc1_.setTabInactive();
               }
               _loc1_.dispose();
            }
            _loc2_ = _window.findChildByName(_loc3_.tabButtonName) as ITabButtonWindow;
            _loc2_.removeEventListener("WE_SELECTED",onTabSelected);
         }
         _SafeStr_5431 = null;
         _SafeStr_5375 = null;
         _SafeStr_5622 = false;
         _window.dispose();
         _window = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get tabContext() : ITabContextWindow
      {
         return _window.findChildByName("tab_context") as ITabContextWindow;
      }
      
      private function get headerTitle() : ITextWindow
      {
         return _window.findChildByName("header_title") as ITextWindow;
      }
      
      public function get loadingContainer() : _SafeCls_1828
      {
         return _window.findChildByName("loading_view") as _SafeCls_1828;
      }
      
      public function get discordRegion() : IRegionWindow
      {
         return _window.findChildByName("discord_region") as IRegionWindow;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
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
 * @identifier _SafeCls_2512 = "_-c1l"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5375 = "_-3x"
 * @identifier _SafeStr_5431 = "_-v4"
 * @identifier _SafeStr_5622 = "_-82Y"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_9480 = "_-j1o"
 */
