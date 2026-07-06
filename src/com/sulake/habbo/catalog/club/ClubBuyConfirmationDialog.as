package com.sulake.habbo.catalog.club
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class ClubBuyConfirmationDialog
   {
      
      private var _offer:ClubBuyOfferData;
      
      private var _SafeStr_4593:ClubBuyController;
      
      private var _SafeStr_4550:_SafeCls_2110;
      
      private var _SafeStr_7494:int;
      
      public function ClubBuyConfirmationDialog(param1:ClubBuyController, param2:ClubBuyOfferData, param3:int)
      {
         super();
         _offer = param2;
         _SafeStr_4593 = param1;
         _SafeStr_7494 = param3;
         showConfirmation();
      }
      
      public function dispose() : void
      {
         _SafeStr_4593 = null;
         _offer = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function showConfirmation() : void
      {
         if(!_offer || !_SafeStr_4593)
         {
            return;
         }
         _SafeStr_4550 = _SafeStr_4593.catalog.utils.createWindow("club_buy_confirmation") as _SafeCls_2110;
         if(!_SafeStr_4550)
         {
            return;
         }
         _SafeStr_4550.procedure = windowEventHandler;
         _SafeStr_4550.center();
         if(_SafeStr_4593.catalog.getBoolean("disclaimer.credit_spending.enabled"))
         {
            setDisclaimerAccepted(false);
         }
         else
         {
            _SafeStr_4550.findChildByName("disclaimer").dispose();
            setDisclaimerAccepted(true);
         }
         var _loc1_:_SafeCls_85 = _SafeStr_4593.localization;
         var _loc4_:_SafeCls_2006 = _SafeStr_4593.getPurse();
         var _loc5_:String = _loc4_.hasClubLeft && _loc4_.isVIP ? "extension." : "subscription.";
         var _loc3_:String = _offer.months == 0 ? "days" : "months";
         var _loc2_:String = "catalog.vip.buy.confirm." + _loc5_ + _loc3_;
         _loc1_.registerParameter(_loc2_,"num_" + _loc3_,String(_offer.months == 0 ? _offer.extraDays : _offer.months));
         _SafeStr_4550.findChildByName("subscription_name").caption = _loc1_.getLocalization(_loc2_);
         _loc1_.registerParameter("catalog.vip.buy.confirm.end_date","day",String(_offer.day));
         _loc1_.registerParameter("catalog.vip.buy.confirm.end_date","month",String(_offer.month));
         _loc1_.registerParameter("catalog.vip.buy.confirm.end_date","year",String(_offer.year));
         _SafeStr_4593.catalog.utils.showPriceInContainer(_SafeStr_4550.findChildByName("purchase_cost_box") as _SafeCls_1828,_offer);
      }
      
      private function setDisclaimerAccepted(param1:Boolean) : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _SafeStr_4550.findChildByName("select_button");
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
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(!param1 || !param2 || !_SafeStr_4593 || !_offer)
         {
            return;
         }
         if(param1.type != "WME_CLICK" && param1.type != "WME_DOUBLE_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "spending_disclaimer":
               setDisclaimerAccepted(_SafeCls_1857(param2).isSelected);
               break;
            case "select_button":
               _SafeStr_4593.catalog.doNotCloseAfterVipPurchase();
               _SafeStr_4593.confirmSelection(_offer,_SafeStr_7494);
               break;
            case "header_button_close":
            case "cancel_button":
               _SafeStr_4593.catalog.forgetPageDuringVipPurchase();
               _SafeStr_4593.closeConfirmation();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_7494 = "_-N2s"
 */
