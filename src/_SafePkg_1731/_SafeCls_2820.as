package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2820
   {
      
      private var _SafeStr_8889:int;
      
      private var _SafeStr_9807:String;
      
      private var _SafeStr_8816:Number;
      
      private var _SafeStr_9479:int;
      
      private var _SafeStr_10174:int;
      
      private var _SafeStr_9461:int;
      
      private var _SafeStr_10066:int;
      
      private var _SafeStr_8842:int;
      
      private var _SafeStr_9564:int;
      
      public function _SafeCls_2820(param1:IMessageDataWrapper = null)
      {
         super();
         _SafeStr_8889 = param1.readInteger();
         _SafeStr_9807 = param1.readString();
         _SafeStr_8816 = param1.readDouble();
         _SafeStr_9479 = param1.readInteger();
         _SafeStr_10174 = param1.readInteger();
         _SafeStr_9461 = param1.readInteger();
         _SafeStr_10066 = param1.readInteger();
         _SafeStr_8842 = param1.readInteger();
         _SafeStr_9564 = param1.readInteger();
      }
      
      public function get currentHcStreak() : int
      {
         return _SafeStr_8889;
      }
      
      public function get firstSubscriptionDate() : String
      {
         return _SafeStr_9807;
      }
      
      public function get kickbackPercentage() : Number
      {
         return _SafeStr_8816;
      }
      
      public function get totalCreditsMissed() : int
      {
         return _SafeStr_9479;
      }
      
      public function get totalCreditsRewarded() : int
      {
         return _SafeStr_10174;
      }
      
      public function get totalCreditsSpent() : int
      {
         return _SafeStr_9461;
      }
      
      public function get creditRewardForStreakBonus() : int
      {
         return _SafeStr_10066;
      }
      
      public function get creditRewardForMonthlySpent() : int
      {
         return _SafeStr_8842;
      }
      
      public function get timeUntilPayday() : int
      {
         return _SafeStr_9564;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2820 = "_-1K"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_8816 = "_-U2Y"
 * @identifier _SafeStr_8842 = "_-W2"
 * @identifier _SafeStr_8889 = "_-6x"
 * @identifier _SafeStr_9461 = "_-J1a"
 * @identifier _SafeStr_9479 = "_-Jq"
 * @identifier _SafeStr_9564 = "_-P6"
 * @identifier _SafeStr_9807 = "_-J2H"
 * @identifier _SafeStr_10066 = "_-cv"
 * @identifier _SafeStr_10174 = "_-K2j"
 */
