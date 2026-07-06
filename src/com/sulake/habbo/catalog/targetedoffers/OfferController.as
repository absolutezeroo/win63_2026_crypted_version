package com.sulake.habbo.catalog.targetedoffers
{
   import _SafePkg_1714._SafeCls_3151;
   import _SafePkg_1749._SafeCls_3795;
   import _SafePkg_1749._SafeCls_2498;
   import _SafePkg_1749._SafeCls_2561;
   import _SafePkg_1749._SafeCls_3817;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1716._SafeCls_3069;
   import _SafePkg_1716._SafeCls_3741;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.purse.PurseUpdateEvent;
   import com.sulake.habbo.catalog.targetedoffers.data.HabboMallOffer;
   import com.sulake.habbo.catalog.targetedoffers.data.TargetedOffer;
   import com.sulake.habbo.catalog.targetedoffers.util.MallOfferExternalInterfaceHelper;
   import com.sulake.habbo.session.product._SafeCls_80;
   
   public class OfferController implements _SafeCls_80
   {
      
      private var _offerDialog:TargetedOfferDialogView;
      
      private var _SafeStr_6859:MallOfferDialogView;
      
      private var _SafeStr_6366:_SafeCls_47;
      
      private var _SafeStr_6892:TargetedOfferPurchaseConfirmationView;
      
      private var _SafeStr_7337:MallOfferExternalInterfaceHelper;
      
      private var _catalog:HabboCatalog;
      
      private var _disposed:Boolean;
      
      public function OfferController(param1:HabboCatalog)
      {
         super();
         _catalog = param1;
         _catalog.connection.addMessageEvent(new _SafeCls_3741(onTargetedOffer));
         _catalog.connection.addMessageEvent(new _SafeCls_3069(onTargetedOfferNotFound));
         _catalog.events.addEventListener("catalog_purse_update",onPurseUpdate);
         _catalog.sessionDataManager.addProductsReadyEventListener(this);
      }
      
      public function get catalog() : HabboCatalog
      {
         return _catalog;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         destroyView();
         if(_SafeStr_7337)
         {
            _SafeStr_7337.dispose();
            _SafeStr_7337 = null;
         }
      }
      
      public function productDataReady() : void
      {
         _catalog.connection.send(new _SafeCls_2561());
      }
      
      private function onTargetedOffer(param1:_SafeCls_3741) : void
      {
         var _loc3_:_SafeCls_3151 = param1.getParser();
         var _loc2_:TargetedOffer = new TargetedOffer(_loc3_.data);
         if(_loc2_.trackingState == 4)
         {
            minimizeOffer(_loc2_);
         }
         else
         {
            maximizeOffer(_loc2_);
         }
      }
      
      private function onTargetedOfferNotFound(param1:_SafeCls_3069) : void
      {
         _SafeStr_7337 = new MallOfferExternalInterfaceHelper(this);
      }
      
      public function onHabboMallOffer(param1:HabboMallOffer) : void
      {
         if(param1.trackingState == 2)
         {
            return;
         }
         switch(param1.trackingState)
         {
            case 0:
            case 5:
            case 6:
               maximizeMallOffer(param1);
               break;
            case 2:
               return;
            default:
               minimizeMallOffer(param1);
         }
      }
      
      public function maximizeMallOffer(param1:HabboMallOffer) : void
      {
         if(_SafeStr_6859)
         {
            return;
         }
         destroyView();
         _SafeStr_6859 = new MallOfferDialogView(this,param1);
         _catalog.connection.send(new _SafeCls_3817(param1.targetedOfferId,6));
      }
      
      public function minimizeMallOffer(param1:HabboMallOffer, param2:Boolean = false) : void
      {
         destroyView();
         _SafeStr_6366 = new MallOfferMinimizedView(this,param1);
      }
      
      public function onHabboMallOfferOpened(param1:HabboMallOffer) : void
      {
         _catalog.connection.send(new _SafeCls_3817(param1.targetedOfferId,1));
         _catalog.openCreditsHabblet();
         minimizeMallOffer(param1);
      }
      
      public function onHabboMallOfferClosed(param1:HabboMallOffer) : void
      {
         _catalog.connection.send(new _SafeCls_3817(param1.targetedOfferId,4));
         minimizeMallOffer(param1);
      }
      
      public function minimizeOffer(param1:TargetedOffer) : void
      {
         destroyView();
         _SafeStr_6366 = new TargetedOfferMinimizedView(this,param1);
         _catalog.connection.send(new _SafeCls_3795(param1.id,4));
      }
      
      public function maximizeOffer(param1:TargetedOffer) : void
      {
         var _loc2_:String = null;
         if(_offerDialog)
         {
            return;
         }
         destroyView();
         if(!param1.isExpired())
         {
            _loc2_ = getLayoutOverride(param1);
            _offerDialog = new TargetedOfferDialogView(this,param1);
            if(_loc2_ != null && _loc2_.length > 0 && _catalog.assets.hasAsset(_loc2_))
            {
               _offerDialog.buildWindow(_loc2_);
            }
            else
            {
               _offerDialog.buildWindow("targeted_offer_dialog_xml");
            }
            _catalog.connection.send(new _SafeCls_3795(param1.id,1));
         }
      }
      
      public function purchaseTargetedOffer(param1:TargetedOffer, param2:int) : void
      {
         _catalog.connection.send(new _SafeCls_2498(param1.id,param2));
         param1.purchased(param2);
         if(param1.purchaseLimit > 0)
         {
            minimizeOffer(param1);
         }
         else
         {
            destroyView();
         }
      }
      
      public function sendLogEvent(param1:String, param2:String = "") : void
      {
         if(!_catalog || !_catalog.connection)
         {
            return;
         }
         _catalog.connection.send(new _SafeCls_2175("TargetedOffers","FLASH.UNKNOWN",param1,param2));
      }
      
      public function purchaseCredits(param1:TargetedOffer) : void
      {
         sendLogEvent("targeted.offer.open.credits.page.clicked",param1.identifier);
         _catalog.openCreditsHabblet();
      }
      
      public function attachExtension(param1:_SafeCls_1728) : void
      {
         _catalog.toolbar.extensionView.attachExtension("targeted_offer",param1,13);
      }
      
      public function showConfirmation(param1:TargetedOffer, param2:int) : void
      {
         if(_SafeStr_6892)
         {
            return;
         }
         destroyView();
         _SafeStr_6892 = new TargetedOfferPurchaseConfirmationView(this,param1,param2);
      }
      
      private function onPurseUpdate(param1:PurseUpdateEvent) : void
      {
         if(_offerDialog)
         {
            _offerDialog.updateButtonStates();
         }
      }
      
      public function destroyView() : void
      {
         if(_offerDialog)
         {
            _offerDialog.dispose();
            _offerDialog = null;
         }
         if(_SafeStr_6859)
         {
            _SafeStr_6859.dispose();
            _SafeStr_6859 = null;
         }
         if(_SafeStr_6366)
         {
            _catalog.toolbar.extensionView.detachExtension("targeted_offer");
            _SafeStr_6366.dispose();
            _SafeStr_6366 = null;
         }
         if(_SafeStr_6892)
         {
            _SafeStr_6892.dispose();
            _SafeStr_6892 = null;
         }
      }
      
      private function getLayoutOverride(param1:TargetedOffer) : String
      {
         return _catalog.getProperty("targeted.offer.override.layout." + param1.id);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_80 = "_-w1Z"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2498 = "_-Cg"
 * @identifier _SafeCls_2561 = "_-M13"
 * @identifier _SafeCls_3069 = "_-I1N"
 * @identifier _SafeCls_3151 = "_-C1x"
 * @identifier _SafeCls_3741 = "_-im"
 * @identifier _SafeCls_3795 = "_-B1J"
 * @identifier _SafeCls_3817 = "_-pF"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_6366 = "_-JU"
 * @identifier _SafeStr_6859 = "_-w1A"
 * @identifier _SafeStr_6892 = "_-N1M"
 * @identifier _SafeStr_7337 = "_-Vf"
 */
