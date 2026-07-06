package com.sulake.habbo.catalog.collectibles.tabs
{
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer._SafeCls_2754;
   import com.sulake.habbo.catalog.viewer._SafeCls_2160;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2582;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_3898;
   
   public class NftStorePurchaseOffer implements _SafeCls_1800
   {
      
      private var _SafeStr_7021:_SafeCls_3898;
      
      public function NftStorePurchaseOffer(param1:_SafeCls_3898)
      {
         super();
         _SafeStr_7021 = param1;
      }
      
      public function get offerId() : int
      {
         return 0;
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
         return 0;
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
         return _SafeStr_7021.productCode;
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
      
      public function get productCode() : String
      {
         return _SafeStr_7021.productCode;
      }
      
      public function get priceInEmerald() : int
      {
         return _SafeStr_7021.emeraldPrice;
      }
      
      public function get productInfo() : _SafeCls_2582
      {
         return _SafeStr_7021.productInfo;
      }
      
      public function dispose() : void
      {
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function get extraChatStyleCode() : String
      {
         return "";
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return false;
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
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_2754 = "_-1p"
 * @identifier _SafeCls_3898 = "_-F18"
 * @identifier _SafeStr_7021 = "_-D2c"
 */
