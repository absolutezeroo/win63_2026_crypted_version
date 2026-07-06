package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1923
   {
      
      private var _offerId:int;
      
      private var _SafeStr_6145:String;
      
      private var _SafeStr_9645:Boolean;
      
      private var _SafeStr_6678:int;
      
      private var _SafeStr_6823:int;
      
      private var _SafeStr_8380:int;
      
      private var _SafeStr_7308:int;
      
      private var _SafeStr_8008:int;
      
      private var _SafeStr_8547:Boolean;
      
      private var _SafeStr_9099:Boolean;
      
      private var _SafeStr_10233:Boolean;
      
      private var _SafeStr_4699:String;
      
      private var _SafeStr_4946:Vector.<_SafeCls_2311>;
      
      public function _SafeCls_1923(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         super();
         _offerId = param1.readInteger();
         _SafeStr_6145 = param1.readString();
         _SafeStr_9645 = param1.readBoolean();
         _SafeStr_6678 = param1.readInteger();
         _SafeStr_6823 = param1.readInteger();
         _SafeStr_7308 = param1.readInteger();
         _SafeStr_8380 = param1.readInteger();
         _SafeStr_8547 = param1.readBoolean();
         var _loc3_:int = param1.readInteger();
         _SafeStr_4946 = new Vector.<_SafeCls_2311>(0);
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_4946.push(new _SafeCls_2311(param1));
            _loc2_++;
         }
         _SafeStr_8008 = param1.readInteger();
         _SafeStr_9099 = param1.readBoolean();
         _SafeStr_10233 = param1.readBoolean();
         _SafeStr_4699 = param1.readString();
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get localizationId() : String
      {
         return _SafeStr_6145;
      }
      
      public function get isRent() : Boolean
      {
         return _SafeStr_9645;
      }
      
      public function get priceInCredits() : int
      {
         return _SafeStr_6678;
      }
      
      public function get priceInActivityPoints() : int
      {
         return _SafeStr_6823;
      }
      
      public function get products() : Vector.<_SafeCls_2311>
      {
         return _SafeStr_4946;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
      
      public function get priceInSilver() : int
      {
         return _SafeStr_8380;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get giftable() : Boolean
      {
         return _SafeStr_8547;
      }
      
      public function get bundlePurchaseAllowed() : Boolean
      {
         return _SafeStr_9099;
      }
      
      public function get previewImage() : String
      {
         return _SafeStr_4699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1923 = "_-pQ"
 * @identifier _SafeCls_2311 = "_-9x"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4699 = "_-g0"
 * @identifier _SafeStr_4946 = "_-f1H"
 * @identifier _SafeStr_6145 = "_-j1Q"
 * @identifier _SafeStr_6678 = "_-W1j"
 * @identifier _SafeStr_6823 = "_-E1y"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8380 = "_-Z1H"
 * @identifier _SafeStr_8547 = "_-Fn"
 * @identifier _SafeStr_9099 = "_-R1S"
 * @identifier _SafeStr_9645 = "_-X6"
 * @identifier _SafeStr_10233 = "_-dJ"
 */
