package com.sulake.habbo.catalog
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.catalog.viewer._SafeCls_2754;
   import com.sulake.habbo.catalog.viewer._SafeCls_2160;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   
   public interface _SafeCls_1800 extends _SafeCls_47
   {
      
      function get offerId() : int;
      
      function get priceInActivityPoints() : int;
      
      function get activityPointType() : int;
      
      function get priceInCredits() : int;
      
      function get priceInSilver() : int;
      
      function get priceInEmerald() : int;
      
      function get page() : _SafeCls_2128;
      
      function get priceType() : String;
      
      function get product() : _SafeCls_1970;
      
      function get productContainer() : _SafeCls_2754;
      
      function get gridItem() : _SafeCls_2160;
      
      function get localizationId() : String;
      
      function get bundlePurchaseAllowed() : Boolean;
      
      function get isRentOffer() : Boolean;
      
      function get giftable() : Boolean;
      
      function get pricingModel() : String;
      
      function set previewCallbackId(param1:int) : void;
      
      function get previewCallbackId() : int;
      
      function get clubLevel() : int;
      
      function get badgeCode() : String;
      
      function get extraChatStyleCode() : String;
      
      function get isSingleChatStyle() : Boolean;
      
      function set page(param1:_SafeCls_2128) : void;
      
      function get localizationName() : String;
      
      function get localizationDescription() : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2754 = "_-1p"
 */
