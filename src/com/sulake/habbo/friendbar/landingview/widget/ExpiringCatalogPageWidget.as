package com.sulake.habbo.friendbar.landingview.widget
{
   import _SafePkg_1714._SafeCls_4167;
   import _SafePkg_1749._SafeCls_3037;
   import _SafePkg_1716._SafeCls_3117;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.layout.CommonWidgetSettings;
   import com.sulake.habbo.friendbar.landingview.layout.WidgetContainerLayout;
   import com.sulake.habbo.window.widgets._SafeCls_2433;
   
   public class ExpiringCatalogPageWidget implements ILandingViewWidget, ISettingsAwareWidget
   {
      
      private static const REFRESH_PERIOD_IN_MILLIS:Number = 30000;
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _pageName:String = "";
      
      private var _SafeStr_9463:int;
      
      private var _SafeStr_10262:String;
      
      private var _lastRequestTime:Date;
      
      public function ExpiringCatalogPageWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function dispose() : void
      {
         _landingView = null;
         _container = null;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow("expiring_catalog_page"));
         _container.findChildByName("open_catalog_button").procedure = onOpenCatalogButton;
         _container.visible = false;
         _landingView.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3117(onCatalogPage));
         HabboLandingView.positionAfterAndStretch(_container,"page_expiry_title","hdr_line");
      }
      
      public function refresh() : void
      {
         if(_lastRequestTime == null || _lastRequestTime.time + 30000 < new Date().time)
         {
            _landingView.send(new _SafeCls_3037());
            _lastRequestTime = new Date();
         }
      }
      
      private function refreshContent() : void
      {
         if(_pageName == "")
         {
            _container.visible = false;
            return;
         }
         _container.visible = true;
         _container.findChildByName("page_header_txt").caption = getText("landing.view.pageexpiry","page." + _pageName,"header");
         _container.findChildByName("page_desc_txt").caption = getText("landing.view.pageexpiry","page." + _pageName,"desc");
         var _loc1_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_container.findChildByName("promo_bitmap"));
         _loc1_.assetUri = "${image.library.url}reception/catalog_teaser_" + _pageName + ".png";
         refreshTimer();
      }
      
      private function refreshTimer() : void
      {
         var _loc1_:_SafeCls_2270 = _SafeCls_2270(_container.findChildByName("countdown_widget"));
         var _loc2_:_SafeCls_2433 = _SafeCls_2433(_loc1_.widget);
         _loc2_.seconds = _SafeStr_9463;
      }
      
      private function getText(param1:String, param2:String, param3:String) : String
      {
         var _loc4_:String = param1 + (useDefaultLocalization ? "" : "." + param2) + "." + param3;
         return "${" + _loc4_ + "}";
      }
      
      private function get useDefaultLocalization() : Boolean
      {
         return false;
      }
      
      private function onOpenCatalogButton(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _landingView.catalog.openCatalogPage(_pageName);
            _landingView.tracking.trackGoogle("landingView","click_goToExpiringCatalogPage");
         }
      }
      
      public function get disposed() : Boolean
      {
         return _landingView == null;
      }
      
      private function onCatalogPage(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_4167 = _SafeCls_4167(param1.parser);
         _pageName = _loc2_.pageName;
         _SafeStr_9463 = _loc2_.secondsToExpiry;
         _SafeStr_10262 = _loc2_.image;
         refreshContent();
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
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2433 = "_-f1n"
 * @identifier _SafeCls_3037 = "_-oW"
 * @identifier _SafeCls_3117 = "_-D3"
 * @identifier _SafeCls_4167 = "_-E1k"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafeStr_9463 = "_-b1N"
 * @identifier _SafeStr_10262 = "_-j1c"
 */
