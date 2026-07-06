package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2641 implements IMessageParser
   {
      
      public static const SUCCESS:int = 0;
      
      public static const _SafeStr_10272:int = 1;
      
      public static const _SafeStr_10385:int = 2;
      
      public static const _SafeStr_11015:int = 3;
      
      public static const _SafeStr_10315:int = 4;
      
      public static const _SafeStr_11204:int = 5;
      
      public static const _SafeStr_11518:int = 6;
      
      public static const _SafeStr_10451:int = 7;
      
      public static const _SafeStr_10698:int = 8;
      
      private var _SafeStr_7925:String;
      
      private var _SafeStr_7604:String;
      
      private var _SafeStr_6204:int;
      
      public function _SafeCls_2641()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7925 = null;
         _SafeStr_7604 = null;
         _SafeStr_6204 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7925 = param1.readString();
         _SafeStr_7604 = param1.readString();
         _SafeStr_6204 = param1.readInteger();
         return true;
      }
      
      public function get trackId() : String
      {
         return _SafeStr_7925;
      }
      
      public function get rewardId() : String
      {
         return _SafeStr_7604;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2641 = "_-91X"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_7604 = "_-4q"
 * @identifier _SafeStr_7925 = "_-ug"
 * @identifier _SafeStr_10272 = "_-P2U"
 * @identifier _SafeStr_10315 = "_-M0"
 * @identifier _SafeStr_10385 = "_-91S"
 * @identifier _SafeStr_10451 = "_-ZV"
 * @identifier _SafeStr_10698 = "_-w1v"
 * @identifier _SafeStr_11015 = "_-Y1F"
 * @identifier _SafeStr_11204 = "_-ft"
 * @identifier _SafeStr_11518 = "_-sF"
 */
