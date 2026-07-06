package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4497 implements _SafeCls_47
   {
      
      private var _SafeStr_9842:Boolean;
      
      private var _SafeStr_9336:int;
      
      private var _SafeStr_9712:int;
      
      private var _SafeStr_9406:int;
      
      private var _SafeStr_9228:int;
      
      private var _SafeStr_8979:int;
      
      private var _SafeStr_10044:int;
      
      private var _goalCode:String;
      
      private var _SafeStr_9254:int;
      
      private var _SafeStr_6780:Array;
      
      public function _SafeCls_4497(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _SafeStr_6780 = [];
         super();
         _SafeStr_9842 = param1.readBoolean();
         _SafeStr_9336 = param1.readInteger();
         _SafeStr_9712 = param1.readInteger();
         _SafeStr_9406 = param1.readInteger();
         _SafeStr_9228 = param1.readInteger();
         _SafeStr_8979 = param1.readInteger();
         _SafeStr_10044 = param1.readInteger();
         _goalCode = param1.readString();
         _SafeStr_9254 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6780.push(param1.readInteger());
            _loc3_++;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_6780 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6780 == null;
      }
      
      public function get hasGoalExpired() : Boolean
      {
         return _SafeStr_9842;
      }
      
      public function get personalContributionScore() : int
      {
         return _SafeStr_9336;
      }
      
      public function get personalContributionRank() : int
      {
         return _SafeStr_9712;
      }
      
      public function get communityTotalScore() : int
      {
         return _SafeStr_9406;
      }
      
      public function get communityHighestAchievedLevel() : int
      {
         return _SafeStr_9228;
      }
      
      public function get scoreRemainingUntilNextLevel() : int
      {
         return _SafeStr_8979;
      }
      
      public function get percentCompletionTowardsNextLevel() : int
      {
         return _SafeStr_10044;
      }
      
      public function get timeRemainingInSeconds() : int
      {
         return _SafeStr_9254;
      }
      
      public function get rewardUserLimits() : Array
      {
         return _SafeStr_6780;
      }
      
      public function get goalCode() : String
      {
         return _goalCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_4497 = "_-x1O"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_6780 = "_-QH"
 * @identifier _SafeStr_8979 = "_-52J"
 * @identifier _SafeStr_9228 = "_-FK"
 * @identifier _SafeStr_9254 = "_-zL"
 * @identifier _SafeStr_9336 = "_-Z0"
 * @identifier _SafeStr_9406 = "_-MV"
 * @identifier _SafeStr_9712 = "_-Rc"
 * @identifier _SafeStr_9842 = "_-61u"
 * @identifier _SafeStr_10044 = "_-22I"
 */
