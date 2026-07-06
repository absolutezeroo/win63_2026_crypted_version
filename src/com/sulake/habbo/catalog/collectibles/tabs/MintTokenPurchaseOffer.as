package com.sulake.habbo.catalog.collectibles.tabs
{
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer._SafeCls_2754;
   import com.sulake.habbo.catalog.viewer._SafeCls_2160;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2904;
   
   public class MintTokenPurchaseOffer implements _SafeCls_1800
   {
      
      internal var _SafeStr_7675:_SafeCls_2904;
      
      public function MintTokenPurchaseOffer(param1:_SafeCls_2904)
      {
         super();
         _SafeStr_7675 = param1;
      }
      
      public function get offerId() : int
      {
         return _SafeStr_7675.offerId;
      }
      
      public function get priceInActivityPoints() : int
      {
         return 0;
      }
      
      public function get activityPointType() : int
      {
         return 0;
      }
      
      public function get priceInCredits() : int
      {
         return 0;
      }
      
      public function get priceInSilver() : int
      {
         return _SafeStr_7675.silverPrice;
      }
      
      public function get page() : _SafeCls_2128
      {
         return null;
      }
      
      public function get priceType() : String
      {
         return "price_type_silver";
      }
      
      public function get product() : _SafeCls_1970
      {
         return null;
      }
      
      public function get productContainer() : _SafeCls_2754
      {
         return null;
      }
      
      public function get gridItem() : _SafeCls_2160
      {
         return null;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_7675.productCode;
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
         return false;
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
      
      public function set page(param1:_SafeCls_2128) : void
      {
      }
      
      public function get localizationName() : String
      {
         return "";
      }
      
      public function get localizationDescription() : String
      {
         return "";
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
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
 * @identifier _SafeCls_2904 = "_-76"
 * @identifier _SafeStr_7675 = "_-H2y"
 */
