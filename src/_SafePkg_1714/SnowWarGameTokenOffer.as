package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SnowWarGameTokenOffer
   {
      
      private var _offerId:int;
      
      private var _SafeStr_6145:String;
      
      private var _SafeStr_6678:int;
      
      private var _SafeStr_6823:int;
      
      private var _SafeStr_7308:int;
      
      private var _SafeStr_8008:int;
      
      private var _SafeStr_8547:Boolean;
      
      public function SnowWarGameTokenOffer(param1:IMessageDataWrapper)
      {
         super();
         _offerId = param1.readInteger();
         _SafeStr_6145 = param1.readString();
         _SafeStr_6678 = param1.readInteger();
         _SafeStr_6823 = param1.readInteger();
         _SafeStr_7308 = param1.readInteger();
         _SafeStr_8547 = false;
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
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
      
      public function get giftable() : Boolean
      {
         return _SafeStr_8547;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_6145 = "_-j1Q"
 * @identifier _SafeStr_6678 = "_-W1j"
 * @identifier _SafeStr_6823 = "_-E1y"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8547 = "_-Fn"
 */
