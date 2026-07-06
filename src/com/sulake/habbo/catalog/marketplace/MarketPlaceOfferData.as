package com.sulake.habbo.catalog.marketplace
{
   import com.sulake.habbo.room.IStuffData;
   import flash.display.BitmapData;
   
   public class MarketPlaceOfferData implements IMarketPlaceOfferData
   {
      
      public static const _SafeStr_10337:int = 1;
      
      public static const _SafeStr_10371:int = 2;
      
      private var _offerId:int;
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_9275:int;
      
      private var _SafeStr_9357:String;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_8355:int;
      
      private var _SafeStr_9363:int;
      
      private var _imageCallback:int;
      
      private var _status:int;
      
      private var _timeLeftMinutes:int = -1;
      
      private var _offerCount:int;
      
      private var _SafeStr_4582:BitmapData;
      
      private var _statusTime:Number = NaN;
      
      private var _SafeStr_9606:Boolean;
      
      private var _SafeStr_9296:Boolean;
      
      public function MarketPlaceOfferData(param1:int, param2:int, param3:int, param4:String, param5:IStuffData, param6:int, param7:int, param8:int, param9:int = -1, param10:Boolean = false, param11:Boolean = false)
      {
         super();
         _offerId = param1;
         _SafeStr_6628 = param2;
         _SafeStr_9275 = param3;
         _SafeStr_9357 = param4;
         _SafeStr_6565 = param5;
         _SafeStr_8355 = param6;
         _status = param7;
         _SafeStr_9363 = param8;
         _offerCount = param9;
         _SafeStr_9606 = param10;
         _SafeStr_9296 = param11;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4582)
         {
            _SafeStr_4582.dispose();
            _SafeStr_4582 = null;
         }
         if(_SafeStr_6565)
         {
            _SafeStr_6565 = null;
         }
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get furniType() : int
      {
         return _SafeStr_9275;
      }
      
      public function get extraData() : String
      {
         return _SafeStr_9357;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function get price() : int
      {
         return _SafeStr_8355;
      }
      
      public function get averagePrice() : int
      {
         return _SafeStr_9363;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function set image(param1:BitmapData) : void
      {
         if(_SafeStr_4582 != null)
         {
            _SafeStr_4582.dispose();
         }
         _SafeStr_4582 = param1;
      }
      
      public function set imageCallback(param1:int) : void
      {
         _imageCallback = param1;
      }
      
      public function get imageCallback() : int
      {
         return _imageCallback;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get timeLeftMinutes() : int
      {
         return _timeLeftMinutes;
      }
      
      public function set timeLeftMinutes(param1:int) : void
      {
         _timeLeftMinutes = param1;
      }
      
      public function get statusTime() : Number
      {
         return _statusTime;
      }
      
      public function set statusTime(param1:Number) : void
      {
         _statusTime = param1;
      }
      
      public function set price(param1:int) : void
      {
         _SafeStr_8355 = param1;
      }
      
      public function set offerId(param1:int) : void
      {
         _offerId = param1;
      }
      
      public function get offerCount() : int
      {
         return _offerCount;
      }
      
      public function set offerCount(param1:int) : void
      {
         _offerCount = param1;
      }
      
      public function get isUniqueLimitedItem() : Boolean
      {
         return stuffData != null && stuffData.uniqueSerialNumber > 0;
      }
      
      public function get isUsable() : Boolean
      {
         return _SafeStr_9606;
      }
      
      public function get isUsed() : Boolean
      {
         return _SafeStr_9296;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_8355 = "_-J2l"
 * @identifier _SafeStr_9275 = "_-c2"
 * @identifier _SafeStr_9296 = "_-1c"
 * @identifier _SafeStr_9357 = "_-5A"
 * @identifier _SafeStr_9363 = "_-4i"
 * @identifier _SafeStr_9606 = "_-822"
 * @identifier _SafeStr_10337 = "_-O2H"
 * @identifier _SafeStr_10371 = "_-X1o"
 */
