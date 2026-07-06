package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4445
   {
      
      public static const _SafeStr_10959:String = "ACH_HabboWayGraduate1";
      
      public static const _SafeStr_10978:String = "ACH_GuideGroupMember1";
      
      public static const _SafeStr_11028:String = "ACH_SafetyQuizGraduate1";
      
      public static const _SafeStr_10743:String = "ACH_EmailVerification1";
      
      public static const ROOM_ENTRY_1:String = "ACH_RoomEntry1";
      
      public static const ROOM_ENTRY_2:String = "ACH_RoomEntry2";
      
      public static const _SafeStr_10472:String = "ACH_AvatarLooks1";
      
      public static const _SafeStr_10713:String = "ACH_GuideAdvertisementReader1";
      
      private var _SafeStr_8123:int;
      
      private var _SafeStr_7966:int;
      
      private var _badgeCode:String;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_9318:int;
      
      private var _SafeStr_9356:int;
      
      public function _SafeCls_4445(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8123 = param1.readInteger();
         _SafeStr_7966 = param1.readInteger();
         _badgeCode = param1.readString();
         _SafeStr_4597 = param1.readInteger();
         _SafeStr_9318 = param1.readInteger();
         _SafeStr_9356 = param1.readInteger();
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get achievementId() : int
      {
         return _SafeStr_8123;
      }
      
      public function get requiredLevel() : int
      {
         return _SafeStr_7966;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get currentScore() : int
      {
         return _SafeStr_9318;
      }
      
      public function get totalScore() : int
      {
         return _SafeStr_9356;
      }
      
      public function hasProgressDisplay() : Boolean
      {
         switch(badgeCode)
         {
            case "ACH_HabboWayGraduate1":
            case "ACH_SafetyQuizGraduate1":
            case "ACH_EmailVerification1":
            case "ACH_AvatarLooks1":
               return false;
            default:
               return true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4445 = "_-ll"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7966 = "_-ZF"
 * @identifier _SafeStr_8123 = "_-VT"
 * @identifier _SafeStr_9318 = "_-81n"
 * @identifier _SafeStr_9356 = "_-fc"
 * @identifier _SafeStr_10472 = "_-W2s"
 * @identifier _SafeStr_10713 = "_-7E"
 * @identifier _SafeStr_10743 = "_-C2O"
 * @identifier _SafeStr_10959 = "_-a2C"
 * @identifier _SafeStr_10978 = "_-Jm"
 * @identifier _SafeStr_11028 = "_-r1Z"
 */
