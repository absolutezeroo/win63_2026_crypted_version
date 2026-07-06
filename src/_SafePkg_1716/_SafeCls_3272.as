package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3272
   {
      
      private var _offerId:int;
      
      private var _productCode:String;
      
      private var _SafeStr_8384:int;
      
      private var _SafeStr_9703:int;
      
      private var _SafeStr_9103:int;
      
      private var _SafeStr_9175:Boolean;
      
      private var _SafeStr_8844:int;
      
      private var _SafeStr_9252:int;
      
      private var _SafeStr_9883:int;
      
      private var _SafeStr_7611:int;
      
      private var _month:int;
      
      private var _SafeStr_9314:int;
      
      private var _SafeStr_8547:Boolean;
      
      public function _SafeCls_3272(param1:IMessageDataWrapper)
      {
         super();
         _offerId = param1.readInteger();
         _productCode = param1.readString();
         param1.readBoolean();
         _SafeStr_8384 = param1.readInteger();
         _SafeStr_9703 = param1.readInteger();
         _SafeStr_9103 = param1.readInteger();
         _SafeStr_9175 = param1.readBoolean();
         _SafeStr_8844 = param1.readInteger();
         _SafeStr_9252 = param1.readInteger();
         _SafeStr_8547 = param1.readBoolean();
         _SafeStr_9883 = param1.readInteger();
         _SafeStr_7611 = param1.readInteger();
         _month = param1.readInteger();
         _SafeStr_9314 = param1.readInteger();
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get priceCredits() : int
      {
         return _SafeStr_8384;
      }
      
      public function get vip() : Boolean
      {
         return _SafeStr_9175;
      }
      
      public function get months() : int
      {
         return _SafeStr_8844;
      }
      
      public function get extraDays() : int
      {
         return _SafeStr_9252;
      }
      
      public function get daysLeftAfterPurchase() : int
      {
         return _SafeStr_9883;
      }
      
      public function get year() : int
      {
         return _SafeStr_7611;
      }
      
      public function get month() : int
      {
         return _month;
      }
      
      public function get day() : int
      {
         return _SafeStr_9314;
      }
      
      public function get priceActivityPoints() : int
      {
         return _SafeStr_9703;
      }
      
      public function get priceActivityPointType() : int
      {
         return _SafeStr_9103;
      }
      
      public function get isGiftable() : Boolean
      {
         return _SafeStr_8547;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3272 = "_-ZP"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_7611 = "_-O1A"
 * @identifier _SafeStr_8384 = "_-V1h"
 * @identifier _SafeStr_8547 = "_-Fn"
 * @identifier _SafeStr_8844 = "_-y1l"
 * @identifier _SafeStr_9103 = "_-92q"
 * @identifier _SafeStr_9175 = "_-zK"
 * @identifier _SafeStr_9252 = "_-6I"
 * @identifier _SafeStr_9314 = "_-lE"
 * @identifier _SafeStr_9703 = "_-91K"
 * @identifier _SafeStr_9883 = "_-61o"
 */
