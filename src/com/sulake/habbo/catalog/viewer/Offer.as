package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   
   public class Offer implements _SafeCls_1800
   {
      
      public static const PRICING_MODEL_UNKNOWN:String = "pricing_model_unknown";
      
      public static const PRICING_MODEL_SINGLE:String = "pricing_model_single";
      
      public static const PRICING_MODEL_MULTI:String = "pricing_model_multi";
      
      public static const PRICING_MODEL_BUNDLE:String = "pricing_model_bundle";
      
      public static const PRICING_MODEL_FURNI:String = "pricing_model_furniture";
      
      public static const PRICE_TYPE_NONE:String = "price_type_none";
      
      public static const PRICE_TYPE_CREDITS:String = "price_type_credits";
      
      public static const PRICE_TYPE_ACTIVITYPOINTS:String = "price_type_activitypoints";
      
      public static const PRICE_TYPE_CREDITS_AND_ACTIVITYPOINTS:String = "price_type_credits_and_activitypoints";
      
      public static const PRICE_TYPE_SILVER:String = "price_type_silver";
      
      private var _SafeStr_5255:String;
      
      private var _SafeStr_5546:String;
      
      private var _offerId:int;
      
      private var _SafeStr_6145:String;
      
      private var _SafeStr_6678:int;
      
      private var _SafeStr_6823:int;
      
      private var _SafeStr_7308:int;
      
      private var _SafeStr_8380:int;
      
      private var _SafeStr_8547:Boolean;
      
      private var _SafeStr_9759:Boolean;
      
      private var _SafeStr_4734:_SafeCls_2128;
      
      private var _SafeStr_4945:_SafeCls_2754;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8008:int = 0;
      
      private var _badgeCode:String;
      
      private var _extraChatBubbleCode:String;
      
      private var _SafeStr_9099:Boolean = false;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_9502:Boolean;
      
      private var _SafeStr_7581:int;
      
      public function Offer(param1:int, param2:String, param3:Boolean, param4:int, param5:int, param6:int, param7:int, param8:Boolean, param9:int, param10:Vector.<_SafeCls_1970>, param11:Boolean, param12:HabboCatalog)
      {
         super();
         _offerId = param1;
         _SafeStr_6145 = param2;
         _SafeStr_9759 = param3;
         _SafeStr_6678 = param4;
         _SafeStr_6823 = param5;
         _SafeStr_7308 = param6;
         _SafeStr_8380 = param7;
         _SafeStr_8547 = param8;
         _SafeStr_8008 = param9;
         _SafeStr_9099 = param11;
         _catalog = param12;
         _SafeStr_9502 = param10.length == 1 && param10[0].productType == "chat_style" || param10.length == 2 && (param10[0].productType == "chat_style" && param10[1].productType == "b" || param10[0].productType == "b" && param10[1].productType == "chat_style");
         analyzePricingModel(param10);
         analyzePriceType();
         createProductContainer(param10);
         for each(var _loc13_ in param10)
         {
            if(_loc13_.productType == "b")
            {
               _badgeCode = _loc13_.extraParam;
               break;
            }
            if(!isSingleChatStyle && _loc13_.productType == "chat_style")
            {
               _extraChatBubbleCode = _loc13_.extraParam;
               break;
            }
         }
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get page() : _SafeCls_2128
      {
         return _SafeStr_4734;
      }
      
      public function set page(param1:_SafeCls_2128) : void
      {
         _SafeStr_4734 = param1;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_6145;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_6678;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_6823;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
      
      public function get priceInSilver() : int
      {
         return _SafeStr_8380;
      }
      
      public function get giftable() : Boolean
      {
         return _SafeStr_8547;
      }
      
      public function get productContainer() : _SafeCls_2754
      {
         return _SafeStr_4945;
      }
      
      public function get product() : _SafeCls_1970
      {
         return _SafeStr_4945 ? _SafeStr_4945.firstProduct : null;
      }
      
      public function get gridItem() : _SafeCls_2160
      {
         return _SafeStr_4945 as _SafeCls_2160;
      }
      
      public function get pricingModel() : String
      {
         return _SafeStr_5255;
      }
      
      public function get priceType() : String
      {
         return _SafeStr_5546;
      }
      
      public function get previewCallbackId() : int
      {
         return _SafeStr_7581;
      }
      
      public function set previewCallbackId(param1:int) : void
      {
         _SafeStr_7581 = param1;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return _SafeStr_9099;
      }
      
      public function get isRentOffer() : Boolean
      {
         return _SafeStr_9759;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         _offerId = 0;
         _SafeStr_6145 = "";
         _SafeStr_6678 = 0;
         _SafeStr_6823 = 0;
         _SafeStr_7308 = 0;
         _SafeStr_4734 = null;
         _catalog = null;
         if(_SafeStr_4945 != null)
         {
            _SafeStr_4945.dispose();
            _SafeStr_4945 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function createProductContainer(param1:Vector.<_SafeCls_1970>) : void
      {
         switch(_SafeStr_5255)
         {
            case "pricing_model_single":
               _SafeStr_4945 = new SingleProductContainer(this,param1,_catalog);
               break;
            case "pricing_model_multi":
               _SafeStr_4945 = new MultiProductContainer(this,param1,_catalog);
               break;
            case "pricing_model_bundle":
               _SafeStr_4945 = new BundleProductContainer(this,param1,_catalog);
               break;
            default:
               _SafeStr_4945 = new ProductContainer(this,param1,_catalog);
               _SafeCls_51.log("[Offer] Unknown pricing model" + _SafeStr_5255);
         }
      }
      
      private function analyzePricingModel(param1:Vector.<_SafeCls_1970>) : void
      {
         if(isSingleChatStyle)
         {
            _SafeStr_5255 = "pricing_model_single";
            return;
         }
         var _loc2_:Vector.<_SafeCls_1970> = Product.stripAddonProducts(param1);
         if(_loc2_.length == 1)
         {
            if(_loc2_[0].productCount == 1)
            {
               _SafeStr_5255 = "pricing_model_single";
            }
            else
            {
               _SafeStr_5255 = "pricing_model_multi";
            }
         }
         else if(_loc2_.length > 1)
         {
            _SafeStr_5255 = "pricing_model_bundle";
         }
         else
         {
            _SafeStr_5255 = "pricing_model_unknown";
         }
      }
      
      public function get isSingleChatStyle() : Boolean
      {
         return _SafeStr_9502;
      }
      
      private function analyzePriceType() : void
      {
         if(_SafeStr_6678 > 0 && _SafeStr_6823 > 0)
         {
            _SafeStr_5546 = "price_type_credits_and_activitypoints";
         }
         else if(_SafeStr_6678 > 0)
         {
            _SafeStr_5546 = "price_type_credits";
         }
         else if(_SafeStr_6823 > 0)
         {
            _SafeStr_5546 = "price_type_activitypoints";
         }
         else if(_SafeStr_8380 > 0)
         {
            _SafeStr_5546 = "price_type_silver";
         }
         else
         {
            _SafeStr_5546 = "price_type_none";
         }
      }
      
      public function clone() : Offer
      {
         var _loc4_:_SafeCls_2302 = null;
         var _loc2_:Product = null;
         var _loc5_:Vector.<_SafeCls_1970> = new Vector.<_SafeCls_1970>(0);
         var _loc6_:_SafeCls_1908 = _catalog.getProductData(localizationId);
         for each(var _loc3_ in _SafeStr_4945.products)
         {
            _loc4_ = _catalog.getFurnitureData(_loc3_.productClassId,_loc3_.productType);
            _loc2_ = new Product(_loc3_.productType,_loc3_.productClassId,_loc3_.extraParam,_loc3_.productCount,_loc6_,_loc4_,_catalog);
            _loc5_.push(_loc2_);
         }
         var _loc1_:Offer = new Offer(offerId,localizationId,isRentOffer,priceInCredits,priceInActivityPoints,activityPointType,priceInSilver,giftable,clubLevel,_loc5_,bundlePurchaseAllowed,_catalog);
         _loc1_.page = page;
         return _loc1_;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get extraChatStyleCode() : String
      {
         return _extraChatBubbleCode;
      }
      
      public function get localizationName() : String
      {
         var _loc1_:_SafeCls_1908 = _catalog.getProductData(_SafeStr_6145);
         return _loc1_ ? _loc1_.name : "${" + _SafeStr_6145 + "}";
      }
      
      public function get localizationDescription() : String
      {
         var _loc1_:_SafeCls_1908 = _catalog.getProductData(_SafeStr_6145);
         return _loc1_ ? _loc1_.description : "${" + _SafeStr_6145 + "}";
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
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2754 = "_-1p"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_4945 = "_-Kw"
 * @identifier _SafeStr_5255 = "_-B11"
 * @identifier _SafeStr_5546 = "_-H20"
 * @identifier _SafeStr_6145 = "_-j1Q"
 * @identifier _SafeStr_6678 = "_-W1j"
 * @identifier _SafeStr_6823 = "_-E1y"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_7581 = "_-zg"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8380 = "_-Z1H"
 * @identifier _SafeStr_8547 = "_-Fn"
 * @identifier _SafeStr_9099 = "_-R1S"
 * @identifier _SafeStr_9502 = "_-rO"
 * @identifier _SafeStr_9759 = "_-B18"
 */
