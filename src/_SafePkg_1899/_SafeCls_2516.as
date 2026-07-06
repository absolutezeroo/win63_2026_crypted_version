package _SafePkg_1899
{
   import com.sulake.habbo.room.IStuffData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2516
   {
      
      private var _offerId:int;
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_9275:int;
      
      private var _SafeStr_9357:String;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_8355:int;
      
      private var _status:int;
      
      private var _timeLeftMinutes:int = -1;
      
      private var _SafeStr_9363:int;
      
      private var _offerCount:int;
      
      private var _statusTime:Number;
      
      private var _SafeStr_9606:Boolean;
      
      private var _SafeStr_9296:Boolean;
      
      public function _SafeCls_2516(param1:int, param2:int, param3:int, param4:String, param5:IStuffData, param6:int, param7:int, param8:int, param9:int, param10:int = -1, param11:Number = NaN, param12:Boolean = false, param13:Boolean = false)
      {
         super();
         _offerId = param1;
         _SafeStr_6628 = param2;
         _SafeStr_9275 = param3;
         _SafeStr_9357 = param4;
         _SafeStr_6565 = param5;
         _SafeStr_8355 = param6;
         _status = param7;
         _timeLeftMinutes = param8;
         _SafeStr_9363 = param9;
         _offerCount = param10;
         _statusTime = param11;
         _SafeStr_9606 = param12;
         _SafeStr_9296 = param13;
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
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get timeLeftMinutes() : int
      {
         return _timeLeftMinutes;
      }
      
      public function get averagePrice() : int
      {
         return _SafeStr_9363;
      }
      
      public function get offerCount() : int
      {
         return _offerCount;
      }
      
      public function get statusTime() : Number
      {
         return _statusTime;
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
 * @identifier _SafeCls_2516 = "_-I22"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_8355 = "_-J2l"
 * @identifier _SafeStr_9275 = "_-c2"
 * @identifier _SafeStr_9296 = "_-1c"
 * @identifier _SafeStr_9357 = "_-5A"
 * @identifier _SafeStr_9363 = "_-4i"
 * @identifier _SafeStr_9606 = "_-822"
 */
