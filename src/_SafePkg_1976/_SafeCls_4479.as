package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4479
   {
      
      private var _SafeStr_9166:int;
      
      private var _SafeStr_10131:String;
      
      private var _SafeStr_9840:int;
      
      private var _SafeStr_9419:String;
      
      private var _SafeStr_9767:Boolean;
      
      private var _localizedName:String;
      
      public function _SafeCls_4479(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9166 = param1.readInteger();
         _SafeStr_10131 = param1.readString();
         _SafeStr_9840 = param1.readInteger();
         _SafeStr_9419 = param1.readString();
         _SafeStr_9767 = param1.readBoolean();
         _localizedName = param1.readString();
      }
      
      public function get communityGoalId() : int
      {
         return _SafeStr_9166;
      }
      
      public function get communityGoalCode() : String
      {
         return _SafeStr_10131;
      }
      
      public function get userRank() : int
      {
         return _SafeStr_9840;
      }
      
      public function get rewardCode() : String
      {
         return _SafeStr_9419;
      }
      
      public function get badge() : Boolean
      {
         return _SafeStr_9767;
      }
      
      public function get localizedName() : String
      {
         return _localizedName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4479 = "_-81c"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_9166 = "_-7p"
 * @identifier _SafeStr_9419 = "_-C"
 * @identifier _SafeStr_9767 = "_-U2M"
 * @identifier _SafeStr_9840 = "_-t1f"
 * @identifier _SafeStr_10131 = "_-12X"
 */
