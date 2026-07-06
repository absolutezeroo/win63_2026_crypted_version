package com.sulake.habbo.catalog.targetedoffers
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.targetedoffers.data.TargetedOffer;
   
   public class TargetedOfferPurchaseConfirmationView extends OfferView
   {
      
      private var _SafeStr_5777:int;
      
      public function TargetedOfferPurchaseConfirmationView(param1:OfferController, param2:TargetedOffer, param3:int)
      {
         super(param1,param2);
         _SafeStr_5777 = param3;
         _window = _SafeCls_1828(_SafeStr_4593.catalog.windowManager.buildFromXML(XML(_SafeStr_4593.catalog.assets.getAssetByName("targeted_offer_purchase_confirmation_xml").content)));
         var _loc4_:HabboCatalog = _SafeStr_4593.catalog as HabboCatalog;
         if(_loc4_.getBoolean("disclaimer.credit_spending.enabled"))
         {
            setDisclaimerAccepted(false);
         }
         else
         {
            _window.findChildByName("disclaimer").dispose();
            setDisclaimerAccepted(true);
         }
         ITextWindow(_window.findChildByName("product_name")).text = getLocalization(param2.title);
         var _loc5_:_SafeCls_1828 = _window.findChildByName("purchase_cost_box") as _SafeCls_1828;
         _loc4_.utils.showPriceInContainer(_loc5_,param2,param3);
         var _loc6_:ITextWindow = _window.findChildByName("quantity") as ITextWindow;
         if(_loc6_ != null)
         {
            if(param1.catalog.multiplePurchaseEnabled && _SafeStr_5777 > 1)
            {
               _loc6_.text = "X " + _SafeStr_5777;
            }
         }
         _window.procedure = onInput;
         _window.center();
      }
      
      private function setDisclaimerAccepted(param1:Boolean) : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _window.findChildByName("select_button");
         if(_loc2_ == null)
         {
            return;
         }
         if(param1)
         {
            _loc2_.enable();
         }
         else
         {
            _loc2_.disable();
         }
      }
      
      private function onInput(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!_SafeStr_4593)
         {
            return;
         }
         if(param1.type == "WME_DOWN")
         {
            switch(param2.name)
            {
               case "spending_disclaimer":
                  setDisclaimerAccepted(_SafeCls_1857(param2).isSelected);
                  break;
               case "header_button_close":
               case "cancel_button":
                  _SafeStr_4593.maximizeOffer(_offer);
                  break;
               case "buy_button":
                  _SafeStr_4593.purchaseTargetedOffer(_offer,_SafeStr_5777);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5777 = "_-K2"
 */
