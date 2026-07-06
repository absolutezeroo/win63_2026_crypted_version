package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   
   public class FurnitureOffer implements _SafeCls_1800
   {
      
      private var _SafeStr_4620:_SafeCls_2302;
      
      private var _SafeStr_7581:int;
      
      private var _SafeStr_4734:_SafeCls_2128;
      
      private var _SafeStr_4945:FurniProductContainer;
      
      private var _SafeStr_7822:Product;
      
      private var _SafeStr_7986:int;
      
      private var _SafeStr_9841:Boolean;
      
      public function FurnitureOffer(param1:_SafeCls_2302, param2:HabboCatalog, param3:int = -1, param4:Boolean = false, param5:String = null)
      {
         super();
         _SafeStr_4620 = param1;
         _SafeStr_7986 = param3;
         _SafeStr_9841 = param4;
         if(param5 == null || param5.length == 0)
         {
            param5 = _SafeStr_4620.className;
         }
         _SafeStr_4945 = new FurniProductContainer(this,new Vector.<_SafeCls_1970>(0),param2,_SafeStr_4620);
         _SafeStr_7822 = new Product(_SafeStr_4620.type,_SafeStr_4620.id,_SafeStr_4620.customParams,1,param2.getProductData(param5),_SafeStr_4620,param2);
      }
      
      public function dispose() : void
      {
         _SafeStr_4620 = null;
         _SafeStr_4734 = null;
         _SafeStr_7581 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4620 == null;
      }
      
      public function get offerId() : int
      {
         if(_SafeStr_7986 > -1)
         {
            return _SafeStr_7986;
         }
         return isRentOffer ? _SafeStr_4620.rentOfferId : _SafeStr_4620.purchaseOfferId;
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
      
      public function get page() : _SafeCls_2128
      {
         return _SafeStr_4734;
      }
      
      public function get priceType() : String
      {
         return "";
      }
      
      public function get productContainer() : _SafeCls_2754
      {
         return _SafeStr_4945;
      }
      
      public function get product() : _SafeCls_1970
      {
         return _SafeStr_7822;
      }
      
      public function get gridItem() : _SafeCls_2160
      {
         return _SafeStr_4945 as _SafeCls_2160;
      }
      
      public function get localizationId() : String
      {
         return "roomItem.name." + _SafeStr_4620.id;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return false;
      }
      
      public function get isRentOffer() : Boolean
      {
         if(_SafeStr_7986 > -1)
         {
            return _SafeStr_9841;
         }
         return _SafeStr_4620.rentOfferId > -1 && !(_SafeStr_4734 != null && _SafeStr_4734.isBuilderPage);
      }
      
      public function get giftable() : Boolean
      {
         return false;
      }
      
      public function get pricingModel() : String
      {
         return "pricing_model_furniture";
      }
      
      public function set previewCallbackId(param1:int) : void
      {
         _SafeStr_7581 = param1;
      }
      
      public function get previewCallbackId() : int
      {
         return _SafeStr_7581;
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
         _SafeStr_4734 = param1;
      }
      
      public function get localizationName() : String
      {
         var _loc1_:_SafeCls_1908 = _SafeStr_7822 ? _SafeStr_7822.productData : null;
         if(_loc1_ != null && _loc1_.name != null && _loc1_.name.length > 0)
         {
            return _loc1_.name;
         }
         return _SafeStr_4620.localizedName;
      }
      
      public function get localizationDescription() : String
      {
         return _SafeStr_4620.description;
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
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2754 = "_-1p"
 * @identifier _SafeStr_4620 = "_-N2o"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_4945 = "_-Kw"
 * @identifier _SafeStr_7581 = "_-zg"
 * @identifier _SafeStr_7822 = "_-R24"
 * @identifier _SafeStr_7986 = "_-L1a"
 * @identifier _SafeStr_9841 = "_-nl"
 */
