package com.sulake.habbo.catalog.purchase
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   
   public class PlacedObjectPurchaseData implements _SafeCls_47
   {
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_8549:String = "";
      
      private var _SafeStr_4555:int = 0;
      
      private var _SafeStr_4557:int = 0;
      
      private var _SafeStr_4615:int = 0;
      
      private var _offerId:int;
      
      private var _SafeStr_7671:int;
      
      private var _SafeStr_6321:_SafeCls_1908;
      
      private var _SafeStr_4620:_SafeCls_2302;
      
      private var _SafeStr_6097:String;
      
      public function PlacedObjectPurchaseData(param1:int, param2:int, param3:int, param4:String, param5:int, param6:int, param7:int, param8:_SafeCls_1800)
      {
         super();
         _SafeStr_6722 = param1;
         _SafeStr_4841 = param2;
         _SafeStr_4689 = param3;
         _SafeStr_8549 = param4;
         _SafeStr_4555 = param5;
         _SafeStr_4557 = param6;
         _SafeStr_4615 = param7;
         setOfferData(param8);
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         _SafeStr_6321 = null;
         _SafeStr_4620 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function setOfferData(param1:_SafeCls_1800) : void
      {
         _offerId = param1.offerId;
         _SafeStr_7671 = param1.product.productClassId;
         _SafeStr_6321 = param1.product.productData;
         _SafeStr_4620 = param1.product.furnitureData;
         _SafeStr_6097 = param1.product.extraParam;
      }
      
      public function toString() : String
      {
         return [_SafeStr_6722,_SafeStr_4841,_SafeStr_4689,_SafeStr_8549,_SafeStr_4555,_SafeStr_4557,_SafeStr_4615,_offerId,_SafeStr_7671].toString();
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get wallLocation() : String
      {
         return _SafeStr_8549;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productClassId() : int
      {
         return _SafeStr_7671;
      }
      
      public function get extraParameter() : String
      {
         return _SafeStr_6097;
      }
      
      public function get furniData() : _SafeCls_2302
      {
         return _SafeStr_4620;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4620 = "_-N2o"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6097 = "_-q1p"
 * @identifier _SafeStr_6321 = "_-AL"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7671 = "_-nf"
 * @identifier _SafeStr_8549 = "_-B2F"
 */
