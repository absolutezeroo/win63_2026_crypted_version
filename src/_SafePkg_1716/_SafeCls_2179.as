package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2179
   {
      
      public static const _SafeStr_10847:int = 0;
      
      public static const _SafeStr_10596:int = 1;
      
      public static const _SafeStr_10725:int = 2;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_6812:int;
      
      private var _itemName:String;
      
      private var _SafeStr_9213:String;
      
      private var _SafeStr_10057:String;
      
      private var _productCode:String;
      
      private var _SafeStr_9608:int;
      
      private var _expirationTime:int;
      
      public function _SafeCls_2179(param1:IMessageDataWrapper)
      {
         super();
         if(!param1)
         {
            return;
         }
         _SafeStr_6812 = param1.readInteger();
         _itemName = param1.readString();
         _SafeStr_9213 = param1.readString();
         _SafeStr_4778 = param1.readInteger();
         switch(_SafeStr_4778)
         {
            case 0:
               _SafeStr_10057 = param1.readString();
               break;
            case 1:
               _SafeStr_9608 = param1.readInteger();
               break;
            case 2:
               _productCode = param1.readString();
         }
         var _loc2_:int = param1.readInteger();
         _expirationTime = _loc2_ > 0 ? _loc2_ * 1000 + getTimer() : 0;
      }
      
      public function get position() : int
      {
         return _SafeStr_6812;
      }
      
      public function get itemName() : String
      {
         return _itemName;
      }
      
      public function get itemPromoImage() : String
      {
         return _SafeStr_9213;
      }
      
      public function get cataloguePageLocation() : String
      {
         return _SafeStr_10057;
      }
      
      public function get offerExpires() : Boolean
      {
         return _expirationTime > 0;
      }
      
      public function get secondsToExpiration() : int
      {
         return _expirationTime - getTimer();
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get productOfferID() : int
      {
         return _SafeStr_9608;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2179 = "_-1l"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6812 = "_-Jo"
 * @identifier _SafeStr_9213 = "_-WI"
 * @identifier _SafeStr_9608 = "_-hj"
 * @identifier _SafeStr_10057 = "_-f1d"
 * @identifier _SafeStr_10596 = "_-P1S"
 * @identifier _SafeStr_10725 = "_-L2s"
 * @identifier _SafeStr_10847 = "_-c1q"
 */
