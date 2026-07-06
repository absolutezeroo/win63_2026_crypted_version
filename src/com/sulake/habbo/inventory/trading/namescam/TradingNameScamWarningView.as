package com.sulake.habbo.inventory.trading.namescam
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class TradingNameScamWarningView implements _SafeCls_47
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const CLOSE_LOCK_SECONDS:int = 6;
      
      private static const SECTION_PADDING:int = 6;
      
      private var _SafeStr_4593:TradingNameScamWarningController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5547:Timer;
      
      private var _SafeStr_5571:int = 0;
      
      private var _disposed:Boolean;
      
      public function TradingNameScamWarningView(param1:TradingNameScamWarningController, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _localization = param4;
         _window = param2.buildFromXML(XML(XmlAsset(param3.getAssetByName("inventory_trading_name_scam_warning_xml")).content),1) as _SafeCls_2110;
         _window.enableLookupCache();
         _SafeStr_5547 = new Timer(1000,6);
         _SafeStr_5547.addEventListener("timer",onCloseLockTimer);
         headerCloseButton.addEventListener("WME_CLICK",onWindowClose);
         dismissButton.addEventListener("WME_CLICK",onWindowClose);
         openProfileButton.addEventListener("WME_CLICK",onOpenProfileClicked);
      }
      
      public function show(param1:TradingNameScamWarningData) : void
      {
         var _loc2_:_SafeCls_1829 = null;
         if(_disposed || param1 == null)
         {
            return;
         }
         _window.caption = _localization.getLocalization("inventory.trading.namescam.title");
         warningText.text = _localization.getLocalizationWithParams("inventory.trading.namescam.warning","","trader_name",param1.tradedUserName);
         warningText.height = warningText.textHeight + 6;
         traderLabel.text = _localization.getLocalization("inventory.trading.namescam.trader");
         traderNameText.text = param1.tradedUserName;
         openProfileButton.id = param1.tradedUserId;
         var _loc3_:_SafeCls_2592 = traderAvatar.widget as _SafeCls_2592;
         if(_loc3_ != null)
         {
            _loc3_.figure = param1.tradedUserFigure;
            _loc3_.userId = param1.tradedUserId;
         }
         updateMatchesSection(roomMatchesSection,roomMatchesHeader,roomMatchesText,"inventory.trading.namescam.similar_in_room",param1.similarInRoom);
         updateMatchesSection(friendMatchesSection,friendMatchesHeader,friendMatchesText,"inventory.trading.namescam.similar_in_friends",param1.similarInFriends);
         startCloseLockCountdown();
         if(_window.parent == null)
         {
            _loc2_ = _windowManager.getDesktop(1);
            if(_loc2_ != null)
            {
               _loc2_.addChild(_window);
            }
         }
         _window.center();
         _window.activate();
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         stopCloseLockCountdown();
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function startCloseLockCountdown() : void
      {
         _SafeStr_5571 = 6;
         _SafeStr_5547.reset();
         _SafeStr_5547.start();
         updateCloseLockUI();
      }
      
      private function stopCloseLockCountdown() : void
      {
         if(_SafeStr_5547 != null)
         {
            _SafeStr_5547.stop();
            _SafeStr_5547.reset();
         }
         _SafeStr_5571 = 0;
         updateCloseLockUI();
      }
      
      private function onCloseLockTimer(param1:TimerEvent) : void
      {
         _SafeStr_5571 -= 1;
         if(_SafeStr_5571 <= 0)
         {
            stopCloseLockCountdown();
            return;
         }
         updateCloseLockUI();
      }
      
      private function updateCloseLockUI() : void
      {
         var _loc1_:Boolean = _SafeStr_5571 > 0;
         if(_loc1_)
         {
            dismissButton.disable();
            headerCloseButton.disable();
            closeCountdownText.visible = true;
            closeCountdownText.text = _localization.getLocalizationWithParams("inventory.trading.namescam.close_countdown","","seconds",String(_SafeStr_5571));
         }
         else
         {
            dismissButton.enable();
            headerCloseButton.enable();
            closeCountdownText.text = "";
            closeCountdownText.visible = false;
         }
      }
      
      private function updateMatchesSection(param1:_SafeCls_1828, param2:ITextWindow, param3:ITextWindow, param4:String, param5:Array) : void
      {
         var _loc6_:Boolean = param5 != null && param5.length > 0;
         param1.visible = _loc6_;
         if(!_loc6_)
         {
            param1.height = 0;
            param3.text = "";
            return;
         }
         param2.text = _localization.getLocalization(param4);
         param3.text = param5.join("\r");
         param3.height = param3.textHeight + 6;
         param1.height = param3.y + param3.height + 6;
      }
      
      private function onOpenProfileClicked(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4593.openProfile(openProfileButton.id);
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_SafeStr_5571 > 0)
         {
            return;
         }
         hide();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         headerCloseButton.removeEventListener("WME_CLICK",onWindowClose);
         dismissButton.removeEventListener("WME_CLICK",onWindowClose);
         openProfileButton.removeEventListener("WME_CLICK",onOpenProfileClicked);
         _SafeStr_5547.removeEventListener("timer",onCloseLockTimer);
         hide();
         _SafeStr_5547 = null;
         _window.dispose();
         _window = null;
         _windowManager = null;
         _localization = null;
         _SafeStr_4593 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get headerCloseButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get contentList() : IItemListWindow
      {
         return _window.findChildByName("content_list") as IItemListWindow;
      }
      
      private function get warningText() : ITextWindow
      {
         return _window.findChildByName("warning_text") as ITextWindow;
      }
      
      private function get traderLabel() : ITextWindow
      {
         return _window.findChildByName("trader_label") as ITextWindow;
      }
      
      private function get traderNameText() : ITextWindow
      {
         return _window.findChildByName("trader_name_text") as ITextWindow;
      }
      
      private function get traderAvatar() : _SafeCls_2270
      {
         return _window.findChildByName("trader_avatar") as _SafeCls_2270;
      }
      
      private function get openProfileButton() : _SafeCls_2013
      {
         return _window.findChildByName("open_profile_button") as _SafeCls_2013;
      }
      
      private function get roomMatchesSection() : _SafeCls_1828
      {
         return _window.findChildByName("room_matches_section") as _SafeCls_1828;
      }
      
      private function get roomMatchesHeader() : ITextWindow
      {
         return _window.findChildByName("room_matches_header") as ITextWindow;
      }
      
      private function get roomMatchesText() : ITextWindow
      {
         return _window.findChildByName("room_matches_text") as ITextWindow;
      }
      
      private function get friendMatchesSection() : _SafeCls_1828
      {
         return _window.findChildByName("friend_matches_section") as _SafeCls_1828;
      }
      
      private function get friendMatchesHeader() : ITextWindow
      {
         return _window.findChildByName("friend_matches_header") as ITextWindow;
      }
      
      private function get friendMatchesText() : ITextWindow
      {
         return _window.findChildByName("friend_matches_text") as ITextWindow;
      }
      
      private function get dismissButton() : _SafeCls_2013
      {
         return _window.findChildByName("close_button") as _SafeCls_2013;
      }
      
      private function get closeCountdownText() : ITextWindow
      {
         return _window.findChildByName("close_countdown_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5547 = "_-M1K"
 * @identifier _SafeStr_5571 = "_-xU"
 */
