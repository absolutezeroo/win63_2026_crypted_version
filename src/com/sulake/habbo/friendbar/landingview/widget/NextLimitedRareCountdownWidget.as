package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_1749._SafeCls_3320;
   import _SafePkg_1716._SafeCls_3012;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.session.product._SafeCls_80;
   import com.sulake.habbo.window.widgets._SafeCls_2433;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class NextLimitedRareCountdownWidget implements ILandingViewWidget, _SafeCls_80, ISettingsAwareWidget
   {
      
      private static const REFRESH_PERIOD_IN_MILLIS:Number = 30000;
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_7801:int = 0;
      
      private var _SafeStr_7494:int;
      
      private var _offerId:int;
      
      private var _SafeStr_4977:String;
      
      private var _lastRequestTime:Date;
      
      private var _SafeStr_5453:Timer;
      
      public function NextLimitedRareCountdownWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_5453 != null)
            {
               _SafeStr_5453.stop();
               _SafeStr_5453 = null;
            }
            _landingView = null;
            _container = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _container == null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow("next_ltd_available"));
         _container.findChildByName("get").procedure = onOpenCatalogButton;
         _container.findChildByName("catalogue_button").procedure = onOpenCatalogButton;
         _container.visible = false;
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3012(onLimitedOfferAppearingNextMessage));
         requestLimitedOfferAppearingNextMessage(null);
      }
      
      private function requestLimitedOfferAppearingNextMessage(param1:TimerEvent) : void
      {
         if(!_landingView.getBoolean("next.limited.rare.countdown.widget.disabled"))
         {
            _landingView.communicationManager.connection.send(new _SafeCls_3320());
         }
      }
      
      public function refresh() : void
      {
         if(_lastRequestTime == null || _lastRequestTime.time + 30000 < new Date().time)
         {
            requestLimitedOfferAppearingNextMessage(null);
            _lastRequestTime = new Date();
         }
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function productDataReady() : void
      {
         refreshContent();
      }
      
      private function refreshContent() : void
      {
         if(disposed)
         {
            return;
         }
         if(_landingView.getProductData(_SafeStr_4977,this) != null)
         {
            _container.findChildByName("get").caption = _landingView.getProductData(_SafeStr_4977,this).name;
         }
         if(_SafeStr_7494 >= 0)
         {
            _container.visible = true;
            _container.findChildByName("get").visible = true;
            _container.findChildByName("countdown").visible = false;
         }
         else if(_SafeStr_7801 > 0)
         {
            _container.visible = true;
            _container.findChildByName("get").visible = false;
            _container.findChildByName("countdown").visible = true;
         }
         else
         {
            _container.visible = false;
         }
         refreshTimer();
      }
      
      private function refreshTimer() : void
      {
         var _loc1_:_SafeCls_2270 = _SafeCls_2270(_container.findChildByName("countdown"));
         var _loc2_:_SafeCls_2433 = _SafeCls_2433(_loc1_.widget);
         _loc2_.seconds = _SafeStr_7801;
         _loc2_.running = true;
      }
      
      private function setModeSwitchTimer(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         if(_SafeStr_5453 != null)
         {
            _SafeStr_5453.stop();
            _SafeStr_5453 = null;
         }
         _SafeStr_5453 = new Timer((param1 + 1) * 1000,1);
         _SafeStr_5453.addEventListener("timer",requestLimitedOfferAppearingNextMessage);
         _SafeStr_5453.start();
      }
      
      private function onLimitedOfferAppearingNextMessage(param1:_SafeCls_3012) : void
      {
         _SafeStr_7801 = param1.getParser().appearsInSeconds;
         _SafeStr_7494 = param1.getParser().pageId;
         _offerId = param1.getParser().offerId;
         _SafeStr_4977 = param1.getParser().productType;
         refreshContent();
         setModeSwitchTimer(_SafeStr_7801);
      }
      
      private function onOpenCatalogButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.catalog.openCatalogPageById(_SafeStr_7494,_offerId,"NORMAL");
            _landingView.tracking.trackGoogle("landingView","click_goToNextLimitedCatalogPage");
         }
      }
      
      public function set settings(param1:CommonWidgetSettings) : void
      {
         WidgetContainerLayout.applyCommonWidgetSettings(_container,param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_80 = "_-w1Z"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2433 = "_-f1n"
 * @identifier _SafeCls_3012 = "_-31g"
 * @identifier _SafeCls_3320 = "_-Pz"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_4977 = "_-3U"
 * @identifier _SafeStr_5453 = "_-IC"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_7801 = "_-V1d"
 */
