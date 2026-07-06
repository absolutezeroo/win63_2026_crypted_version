package com.sulake.habbo.catalog.offers
{
   import _SafePkg_2010._SafeCls_2555;
   import _SafePkg_1810._SafeCls_3711;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class OfferCenter implements IOfferCenter, _SafeCls_47
   {
      
      private static const PROVIDER_POLLING_FREQUENCY:int = 1800000;
      
      private var _disposed:Boolean;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _catalog:IHabboCatalog;
      
      private var _offerExtension:IOfferExtension;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6378:IOfferProvider;
      
      private var _providers:Vector.<IOfferProvider>;
      
      private var _SafeStr_6994:Vector.<OfferReward>;
      
      private var _SafeStr_7033:_SafeCls_1728;
      
      private var _SafeStr_5726:Timer;
      
      private var _offerRewardDeliveredMessageEvent:_SafeCls_2555;
      
      public function OfferCenter(param1:_SafeCls_63, param2:_SafeCls_76, param3:IHabboCatalog)
      {
         super();
         _windowManager = param1;
         _assets = param2;
         _catalog = param3;
         _offerRewardDeliveredMessageEvent = new _SafeCls_2555(onOfferRewardDelivered);
         _catalog.connection.addMessageEvent(_offerRewardDeliveredMessageEvent);
         _providers = new Vector.<IOfferProvider>(0);
         _providers.push(new SupersonicProvider(this));
         _providers.push(new SponsorPayProvider(this));
         _SafeStr_6994 = new Vector.<OfferReward>(0);
         _SafeStr_5726 = new Timer(1800000);
         _SafeStr_5726.addEventListener("timer",onPollTimer);
         _SafeStr_5726.start();
         onPollTimer(null);
      }
      
      private function onPollTimer(param1:TimerEvent) : void
      {
         if(_providers == null)
         {
            return;
         }
         for each(var _loc2_ in _providers)
         {
            if(_loc2_.enabled)
            {
               _loc2_.load();
            }
         }
      }
      
      private function getNextProvider() : IOfferProvider
      {
         if(_providers == null)
         {
            return null;
         }
         for each(var _loc1_ in _providers)
         {
            if(_loc1_.enabled && _loc1_.videoAvailable)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function onOfferRewardDelivered(param1:_SafeCls_2555) : void
      {
         var _loc2_:_SafeCls_3711 = param1.getParser();
         addReward(_loc2_.name,_loc2_.contentType,_loc2_.classId);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_providers != null)
         {
            for each(var _loc1_ in _providers)
            {
               _loc1_.dispose();
            }
            _providers = null;
         }
         if(_SafeStr_5726 != null)
         {
            _SafeStr_5726.stop();
            _SafeStr_5726 = null;
         }
         _catalog.connection.removeMessageEvent(_offerRewardDeliveredMessageEvent);
         _offerRewardDeliveredMessageEvent = null;
         _SafeStr_6994 = null;
         _offerExtension = null;
         _windowManager = null;
         _catalog = null;
         _assets = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function set offerExtension(param1:IOfferExtension) : void
      {
         _offerExtension = param1;
      }
      
      public function showRewards() : void
      {
         hide();
         _window = _windowManager.buildFromXML(_assets.getAssetByName("offer_center_xml").content as XML) as _SafeCls_1828;
         _window.procedure = windowProcedure;
         _window.center();
         _SafeStr_7033 = IItemListWindow(_window.findChildByName("reward_list")).removeListItemAt(0);
         populateRewardList();
      }
      
      public function showVideo() : void
      {
         if(_SafeStr_6378 != null)
         {
            _SafeStr_6378.showVideo();
         }
      }
      
      public function get showingVideo() : Boolean
      {
         return _SafeStr_6378 != null && _SafeStr_6378.showingPopup;
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK" || !visible)
         {
            return;
         }
         var _loc3_:String = param2.name;
         if("header_button_close" === _loc3_)
         {
            hide();
         }
      }
      
      private function hide() : void
      {
         if(_window != null)
         {
            _SafeStr_7033.dispose();
            _SafeStr_7033 = null;
            _window.dispose();
            _window = null;
         }
      }
      
      private function addReward(param1:String, param2:String, param3:int) : void
      {
         var _loc4_:OfferReward = new OfferReward(param1,param2,param3);
         _SafeStr_6994.unshift(_loc4_);
         if(visible)
         {
            IItemListWindow(_window.findChildByName("reward_list")).addListItemAt(createRewardItem(_loc4_),0);
         }
         else if(_offerExtension != null)
         {
            _offerExtension.indicateRewards();
         }
      }
      
      public function get configuration() : _SafeCls_49
      {
         return _catalog as _SafeCls_49;
      }
      
      public function updateVideoStatus() : void
      {
         if(_offerExtension != null)
         {
            _SafeStr_6378 = getNextProvider();
            _offerExtension.indicateVideoAvailable(_SafeStr_6378 != null && _SafeStr_6378.videoAvailable);
         }
      }
      
      private function populateRewardList() : void
      {
         if(!visible)
         {
            return;
         }
         var _loc2_:IItemListWindow = _window.findChildByName("reward_list") as IItemListWindow;
         _loc2_.destroyListItems();
         for each(var _loc1_ in _SafeStr_6994)
         {
            _loc2_.addListItem(createRewardItem(_loc1_));
         }
      }
      
      private function createRewardItem(param1:OfferReward) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1828 = _SafeStr_7033.clone() as _SafeCls_1828;
         _loc2_.findChildByName("reward_date").caption = new Date().toLocaleString();
         _loc2_.findChildByName("reward_name").caption = param1.name;
         _catalog.displayProductIcon(param1.contentType,param1.classId,_SafeCls_2133(_loc2_.findChildByName("reward_icon")));
         return _loc2_;
      }
      
      private function get visible() : Boolean
      {
         return _window != null && !_window.disposed && Boolean(_window.visible);
      }
      
      public function showSuccess() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2555 = "_-x1b"
 * @identifier _SafeCls_3711 = "_-BM"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_5726 = "_-a1G"
 * @identifier _SafeStr_6378 = "_-Ed"
 * @identifier _SafeStr_6994 = "_-2r"
 * @identifier _SafeStr_7033 = "_-C15"
 */
