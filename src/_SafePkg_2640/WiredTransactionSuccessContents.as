package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.rules.TradeRequirementRule;
   
   public class WiredTransactionSuccessContents
   {
      
      public static const _SafeStr_11000:int = 2;
      
      private var _SafeStr_9839:int;
      
      private var _SafeStr_8414:int;
      
      private var _SafeStr_9942:TradeRequirementRule;
      
      private var _SafeStr_7642:String;
      
      private var _SafeStr_9817:Boolean;
      
      public function WiredTransactionSuccessContents(param1:int, param2:IMessageDataWrapper)
      {
         super();
         _SafeStr_9839 = param1;
         _SafeStr_8414 = param2.readInteger();
         if(_SafeStr_8414 == 2 && param2.bytesAvailable > 0)
         {
            _SafeStr_9942 = TradeRequirementRule.readFromMessage(param2);
            _SafeStr_7642 = param2.readString();
            _SafeStr_9817 = param2.readBoolean();
         }
      }
      
      public function get internalId() : int
      {
         return _SafeStr_9839;
      }
      
      public function get transactionSuccessTypeId() : int
      {
         return _SafeStr_8414;
      }
      
      public function get rewardContents() : TradeRequirementRule
      {
         return _SafeStr_9942;
      }
      
      public function get rewardText() : String
      {
         return _SafeStr_7642;
      }
      
      public function get openByDefault() : Boolean
      {
         return _SafeStr_9817;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_7642 = "_-Po"
 * @identifier _SafeStr_8414 = "_-g1s"
 * @identifier _SafeStr_9817 = "_-Iq"
 * @identifier _SafeStr_9839 = "_-22f"
 * @identifier _SafeStr_9942 = "_-2k"
 * @identifier _SafeStr_11000 = "_-8J"
 */
