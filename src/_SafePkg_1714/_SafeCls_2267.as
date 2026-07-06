package _SafePkg_1714
{
   import _SafePkg_1716._SafeCls_1923;
   import _SafePkg_1716._SafeCls_3654;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2267 implements IMessageParser
   {
      
      private var _SafeStr_9366:int;
      
      private var _SafeStr_7456:int;
      
      private var _offers:Array;
      
      private var _SafeStr_6457:_SafeCls_481;
      
      public function _SafeCls_2267()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_6457)
         {
            _SafeStr_6457.dispose();
            _SafeStr_6457 = null;
         }
         _offers = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_3654 = null;
         _SafeStr_9366 = param1.readInteger();
         _SafeStr_7456 = param1.readInteger();
         _offers = [];
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _offers.push(new _SafeCls_1923(param1));
            _loc4_++;
         }
         _SafeStr_6457 = new _SafeCls_481();
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new _SafeCls_3654(param1);
            _SafeStr_6457.add(_loc2_.offerId,_loc2_);
            _loc4_++;
         }
         return true;
      }
      
      public function get daysUntilNextGift() : int
      {
         return _SafeStr_9366;
      }
      
      public function get giftsAvailable() : int
      {
         return _SafeStr_7456;
      }
      
      public function get offers() : Array
      {
         return _offers;
      }
      
      public function get giftData() : _SafeCls_481
      {
         return _SafeStr_6457;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1923 = "_-pQ"
 * @identifier _SafeCls_2267 = "_-j8"
 * @identifier _SafeCls_3654 = "_-yk"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_6457 = "_-B1G"
 * @identifier _SafeStr_7456 = "_-J2I"
 * @identifier _SafeStr_9366 = "_-d1T"
 */
