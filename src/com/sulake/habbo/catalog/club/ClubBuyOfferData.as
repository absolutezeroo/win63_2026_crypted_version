package com.sulake.habbo.catalog.club
{
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer._SafeCls_2754;
   import com.sulake.habbo.catalog.viewer._SafeCls_2160;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   
   public class ClubBuyOfferData implements _SafeCls_1800
   {
      
      private var _offerId:int;
      
      private var _productCode:String;
      
      private var _SafeStr_8384:int;
      
      private var _SafeStr_9703:int;
      
      private var _SafeStr_9103:int;
      
      private var _SafeStr_9175:Boolean;
      
      private var _SafeStr_8844:int;
      
      private var _SafeStr_9883:int;
      
      private var _SafeStr_4734:_SafeCls_2128;
      
      private var _SafeStr_7611:int;
      
      private var _month:int;
      
      private var _SafeStr_9314:int;
      
      private var _SafeStr_6097:String;
      
      private var _SafeStr_8817:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9252:int;
      
      private var _SafeStr_8547:Boolean;
      
      public function ClubBuyOfferData(param1:int, param2:String, param3:int, param4:int, param5:int, param6:Boolean, param7:int, param8:int, param9:int, param10:int, param11:int, param12:int, param13:Boolean = false)
      {
         super();
         _offerId = param1;
         _productCode = param2;
         _SafeStr_8384 = param3;
         _SafeStr_9703 = param4;
         _SafeStr_9103 = param5;
         _SafeStr_9175 = param6;
         _SafeStr_8844 = param7;
         _SafeStr_9252 = param8;
         _SafeStr_9883 = param9;
         _SafeStr_7611 = param10;
         _month = param11;
         _SafeStr_9314 = param12;
         _SafeStr_8547 = param13;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_4734 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get extraParameter() : String
      {
         return _SafeStr_6097;
      }
      
      public function set extraParameter(param1:String) : void
      {
         _SafeStr_6097 = param1;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get priceCredits() : int
      {
         return _SafeStr_8384;
      }
      
      public function get vip() : Boolean
      {
         return _SafeStr_9175;
      }
      
      public function get months() : int
      {
         return _SafeStr_8844;
      }
      
      public function get daysLeftAfterPurchase() : int
      {
         return _SafeStr_9883;
      }
      
      public function get year() : int
      {
         return _SafeStr_7611;
      }
      
      public function get month() : int
      {
         return _month;
      }
      
      public function get day() : int
      {
         return _SafeStr_9314;
      }
      
      public function get isGiftable() : Boolean
      {
         return _SafeStr_8547;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_9703;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_9103;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_8384;
      }
      
      public function get page() : _SafeCls_2128
      {
         return _SafeStr_4734;
      }
      
      public function get priceType() : String
      {
         return "price_type_credits";
      }
      
      public function get productContainer() : _SafeCls_2754
      {
         return null;
      }
      
      public function get product() : _SafeCls_1970
      {
         return productContainer ? productContainer.firstProduct : null;
      }
      
      public function get gridItem() : _SafeCls_2160
      {
         return null;
      }
      
      public function get localizationId() : String
      {
         return _productCode;
      }
      
      public function set page(param1:_SafeCls_2128) : void
      {
         _SafeStr_4734 = param1;
      }
      
      public function get upgradeHcPeriodToVip() : Boolean
      {
         return _SafeStr_8817;
      }
      
      public function set upgradeHcPeriodToVip(param1:Boolean) : void
      {
         _SafeStr_8817 = param1;
      }
      
      public function get extraDays() : int
      {
         return _SafeStr_9252;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return false;
      }
      
      public function get isRentOffer() : Boolean
      {
         return false;
      }
      
      public function get giftable() : Boolean
      {
         return _SafeStr_8547;
      }
      
      public function get pricingModel() : String
      {
         return "";
      }
      
      public function set previewCallbackId(param1:int) : void
      {
      }
      
      public function get previewCallbackId() : int
      {
         return 0;
      }
      
      public function get clubLevel() : int
      {
         return 0;
      }
      
      public function get badgeCode() : String
      {
         return "";
      }
      
      public function get extraChatStyleCode() : String
      {
         return "";
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return false;
      }
      
      public function get localizationName() : String
      {
         return "${" + localizationId + "}";
      }
      
      public function get localizationDescription() : String
      {
         return "${" + localizationId + "}";
      }
      
      public function get priceInSilver() : int
      {
         return -1;
      }
      
      public function get priceInEmerald() : int
      {
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2754 = "_-1p"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_6097 = "_-q1p"
 * @identifier _SafeStr_7611 = "_-O1A"
 * @identifier _SafeStr_8384 = "_-V1h"
 * @identifier _SafeStr_8547 = "_-Fn"
 * @identifier _SafeStr_8817 = "_-C1M"
 * @identifier _SafeStr_8844 = "_-y1l"
 * @identifier _SafeStr_9103 = "_-92q"
 * @identifier _SafeStr_9175 = "_-zK"
 * @identifier _SafeStr_9252 = "_-6I"
 * @identifier _SafeStr_9314 = "_-lE"
 * @identifier _SafeStr_9703 = "_-91K"
 * @identifier _SafeStr_9883 = "_-61o"
 */
