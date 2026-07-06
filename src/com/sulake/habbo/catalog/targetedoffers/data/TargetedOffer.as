package com.sulake.habbo.catalog.targetedoffers.data
{
   import _SafePkg_1716._SafeCls_3518;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.catalog.viewer._SafeCls_2754;
   import com.sulake.habbo.catalog.viewer._SafeCls_2160;
   import com.sulake.habbo.catalog.viewer._SafeCls_2128;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import flash.utils.getTimer;
   
   public class TargetedOffer extends _SafeCls_3518 implements _SafeCls_1800
   {
      
      public static const _SafeStr_10852:int = 10;
      
      public function TargetedOffer(param1:_SafeCls_3518 = null)
      {
         super(param1);
      }
      
      public function get offerId() : int
      {
         return 0;
      }
      
      public function get page() : _SafeCls_2128
      {
         return null;
      }
      
      public function set page(param1:_SafeCls_2128) : void
      {
      }
      
      public function get priceType() : String
      {
         return "";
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
         return "";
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
      
      public function get previewCallbackId() : int
      {
         return 0;
      }
      
      public function set previewCallbackId(param1:int) : void
      {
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
         return "";
      }
      
      public function get localizationDescription() : String
      {
         return "";
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function isExpired() : Boolean
      {
         return _expirationTime > 0 && getSecondsRemaining() <= 0;
      }
      
      public function getSecondsRemaining() : int
      {
         var _loc1_:uint = (_expirationTime - getTimer()) / 1000 - 10;
         return Math.max(0,_loc1_);
      }
      
      public function checkPurseBalance(param1:_SafeCls_2006, param2:int) : Boolean
      {
         if(!param1 || param1.credits < _SafeStr_6678 * param2)
         {
            return false;
         }
         if(param1.getActivityPointsForType(_SafeStr_7308) < _SafeStr_6823 * param2)
         {
            return false;
         }
         return true;
      }
      
      public function getLocalizedSubProductNames(param1:IHabboCatalog) : Vector.<String>
      {
         var _loc4_:_SafeCls_1908 = null;
         var _loc2_:Vector.<String> = new Vector.<String>(0);
         for each(var _loc3_ in _SafeStr_6647)
         {
            _loc4_ = param1.getProductData(_loc3_);
            _loc2_.push(_loc4_ ? _loc4_.name : _loc3_);
         }
         return _loc2_;
      }
      
      public function dispose() : void
      {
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
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2754 = "_-1p"
 * @identifier _SafeCls_3518 = "_-Y1z"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_6647 = "_-02r"
 * @identifier _SafeStr_6678 = "_-W1j"
 * @identifier _SafeStr_6823 = "_-E1y"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_10852 = "_-gt"
 */
