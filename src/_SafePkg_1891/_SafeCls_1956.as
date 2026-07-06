package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1956 implements IMessageParser
   {
      
      public static const _SafeStr_10829:int = 1;
      
      public static const _SafeStr_10879:int = 2;
      
      public static const _SafeStr_11341:int = 3;
      
      public static const _SafeStr_11122:int = 4;
      
      private var _productName:String;
      
      private var _SafeStr_10056:int;
      
      private var _SafeStr_9688:int;
      
      private var _SafeStr_9083:int;
      
      private var _SafeStr_9552:int;
      
      private var _SafeStr_9921:Boolean;
      
      private var _SafeStr_9416:Boolean;
      
      private var _SafeStr_9829:int;
      
      private var _SafeStr_9378:int;
      
      private var _SafeStr_9573:int;
      
      private var _SafeStr_8954:int;
      
      public function _SafeCls_1956()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _productName = param1.readString();
         _SafeStr_10056 = param1.readInteger();
         _SafeStr_9688 = param1.readInteger();
         _SafeStr_9083 = param1.readInteger();
         _SafeStr_9552 = param1.readInteger();
         _SafeStr_9921 = param1.readBoolean();
         _SafeStr_9416 = param1.readBoolean();
         _SafeStr_9829 = param1.readInteger();
         _SafeStr_9378 = param1.readInteger();
         _SafeStr_9573 = param1.readInteger();
         if(param1.bytesAvailable)
         {
            _SafeStr_8954 = param1.readInteger();
         }
         return true;
      }
      
      public function get productName() : String
      {
         return _productName;
      }
      
      public function get daysToPeriodEnd() : int
      {
         return _SafeStr_10056;
      }
      
      public function get memberPeriods() : int
      {
         return _SafeStr_9688;
      }
      
      public function get periodsSubscribedAhead() : int
      {
         return _SafeStr_9083;
      }
      
      public function get responseType() : int
      {
         return _SafeStr_9552;
      }
      
      public function get hasEverBeenMember() : Boolean
      {
         return _SafeStr_9921;
      }
      
      public function get isVIP() : Boolean
      {
         return _SafeStr_9416;
      }
      
      public function get pastClubDays() : int
      {
         return _SafeStr_9829;
      }
      
      public function get pastVipDays() : int
      {
         return _SafeStr_9378;
      }
      
      public function get minutesUntilExpiration() : int
      {
         return _SafeStr_9573;
      }
      
      public function get minutesSinceLastModified() : int
      {
         return _SafeStr_8954;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1956 = "_-K0"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_8954 = "_-V2T"
 * @identifier _SafeStr_9083 = "_-KP"
 * @identifier _SafeStr_9378 = "_-X2M"
 * @identifier _SafeStr_9416 = "_-m1C"
 * @identifier _SafeStr_9552 = "_-y12"
 * @identifier _SafeStr_9573 = "_-5d"
 * @identifier _SafeStr_9688 = "_-h1D"
 * @identifier _SafeStr_9829 = "_-l1n"
 * @identifier _SafeStr_9921 = "_-p7"
 * @identifier _SafeStr_10056 = "_-t1W"
 * @identifier _SafeStr_10829 = "_-t1S"
 * @identifier _SafeStr_10879 = "_-b25"
 * @identifier _SafeStr_11122 = "_-g1M"
 * @identifier _SafeStr_11341 = "_-Xm"
 */
