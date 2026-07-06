package com.sulake.habbo.catalog.offers
{
   import flash.events.TimerEvent;
   import flash.external.ExternalInterface;
   import flash.utils.Timer;
   
   public class SponsorPayProvider implements IOfferProvider
   {
      
      private static const LOADED_CALLBACK:String = "sponsorPayLoaded";
      
      private static const ON_START_CALLBACK:String = "sponsorPayOnStart";
      
      private static const NO_OFFERS_CALLBACK:String = "sponsorPayNoOffers";
      
      private static const ON_CLOSE_CALLBACK:String = "sponsorPayOnClose";
      
      private static const ON_CONVERSION_CALLBACK:String = "sponsorPayOnConversion";
      
      private static const _SafeStr_11273:String = "SponsorPay.loadIntegration";
      
      private static const SHOW_VIDEO_FUNCTION:String = "SponsorPay.showVideo";
      
      private static const BACKGROUND_LOAD_FUNCTION:String = "SponsorPay.backgroundLoad";
      
      private static const _SafeStr_10923:int = 150000;
      
      private var _disposed:Boolean;
      
      private var _offerCenter:OfferCenter;
      
      private var _loaded:Boolean;
      
      private var _SafeStr_6648:Boolean;
      
      private var _showingPopup:Boolean;
      
      private var _SafeStr_5390:Timer;
      
      public function SponsorPayProvider(param1:OfferCenter)
      {
         super();
         _offerCenter = param1;
         if(!enabled)
         {
            return;
         }
         ExternalInterface.addCallback("sponsorPayLoaded",sponsorPayLoaded);
         ExternalInterface.addCallback("sponsorPayOnStart",sponsorPayOnStart);
         ExternalInterface.addCallback("sponsorPayNoOffers",sponsorPayNoOffers);
         ExternalInterface.addCallback("sponsorPayOnClose",sponsorPayOnClose);
         ExternalInterface.addCallback("sponsorPayOnConversion",sponsorPayOnConversion);
         _SafeStr_5390 = new Timer(150000,1);
         _SafeStr_5390.addEventListener("timer",onResetTimer);
      }
      
      private function onResetTimer(param1:TimerEvent) : void
      {
         sponsorPayOnClose();
      }
      
      public function load() : void
      {
         if(_loaded)
         {
            sponsorPayLoaded();
            return;
         }
         if(enabled)
         {
            try
            {
               ExternalInterface.call("SponsorPay.loadIntegration",appId);
               _loaded = true;
            }
            catch(e:Error)
            {
               _SafeCls_51.log("External interface not working. Could not call SponsorPay.loadIntegration: " + e);
            }
         }
      }
      
      private function get appId() : String
      {
         return _offerCenter.configuration.getProperty("offers.sponsorpay.appid");
      }
      
      public function showVideo() : void
      {
         if(_loaded && enabled)
         {
            try
            {
               ExternalInterface.call("SponsorPay.showVideo");
               _showingPopup = true;
               _SafeStr_5390.reset();
               _SafeStr_5390.start();
               updateVideoStatus();
            }
            catch(e:Error)
            {
               _SafeCls_51.log("External interface not working. Could not call SponsorPay.showVideo: " + e);
            }
         }
      }
      
      public function sponsorPayLoaded() : void
      {
         if(_showingPopup)
         {
            return;
         }
         _SafeStr_6648 = false;
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("SponsorPay.backgroundLoad");
            }
            else
            {
               _SafeCls_51.log("External interface not available. Could not call SponsorPay.backgroundLoad.");
            }
         }
         catch(e:Error)
         {
            _SafeCls_51.log("External interface not working. Could not call SponsorPay.backgroundLoad: " + e);
         }
      }
      
      public function sponsorPayOnStart(param1:String) : void
      {
         _SafeStr_6648 = true;
         updateVideoStatus();
      }
      
      public function sponsorPayNoOffers() : void
      {
         _SafeStr_6648 = false;
         updateVideoStatus();
      }
      
      public function sponsorPayOnClose() : void
      {
         _showingPopup = false;
         if(_SafeStr_5390)
         {
            _SafeStr_5390.stop();
         }
         try
         {
            if(ExternalInterface.available)
            {
               ExternalInterface.call("SponsorPay.backgroundLoad");
            }
            else
            {
               _SafeCls_51.log("External interface not available. Could not call SponsorPay.backgroundLoad.");
            }
         }
         catch(e:Error)
         {
            _SafeCls_51.log("External interface not working. Could not call SponsorPay.backgroundLoad: " + e);
         }
         finally
         {
            updateVideoStatus();
         }
      }
      
      public function sponsorPayOnConversion() : void
      {
         if(_offerCenter != null)
         {
            _offerCenter.showSuccess();
         }
      }
      
      private function updateVideoStatus() : void
      {
         if(_offerCenter != null)
         {
            _offerCenter.updateVideoStatus();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("sponsorPayLoaded",null);
            ExternalInterface.addCallback("sponsorPayOnStart",null);
            ExternalInterface.addCallback("sponsorPayNoOffers",null);
            ExternalInterface.addCallback("sponsorPayOnClose",null);
            ExternalInterface.addCallback("sponsorPayOnConversion",null);
         }
         if(_SafeStr_5390 != null)
         {
            _SafeStr_5390.removeEventListener("timer",onResetTimer);
            _SafeStr_5390.stop();
            _SafeStr_5390 = null;
         }
         _offerCenter = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get videoAvailable() : Boolean
      {
         return _SafeStr_6648;
      }
      
      public function get showingPopup() : Boolean
      {
         return _showingPopup;
      }
      
      public function get enabled() : Boolean
      {
         return appId != "" && ExternalInterface.available;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeStr_5390 = "_-mL"
 * @identifier _SafeStr_6648 = "_-22P"
 * @identifier _SafeStr_10923 = "_-P2s"
 * @identifier _SafeStr_11273 = "_-y1O"
 */
