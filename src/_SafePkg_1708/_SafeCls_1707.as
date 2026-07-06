package _SafePkg_1708
{
   import _SafePkg_1820._SafeCls_3893;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import flash.utils.Dictionary;
   import flash.utils.describeType;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1707 extends MessageEvent implements IMessageEvent
   {
      
      public static const _SafeStr_11583:int = -1;
      
      public static const _SafeStr_11380:int = -2;
      
      public static const _SafeStr_11072:int = -3;
      
      public static const _SafeStr_10402:int = 0;
      
      public static const _SafeStr_11052:int = 1;
      
      public static const _SafeStr_11458:int = 2;
      
      public static const _SafeStr_11013:int = 3;
      
      public static const _SafeStr_10911:int = 4;
      
      public static const _SafeStr_10508:int = 5;
      
      public static const _SafeStr_10969:int = 10;
      
      public static const _SafeStr_11695:int = 11;
      
      public static const _SafeStr_11048:int = 12;
      
      public static const _SafeStr_10880:int = 13;
      
      public static const _SafeStr_11062:int = 16;
      
      public static const _SafeStr_11296:int = 17;
      
      public static const _SafeStr_11466:int = 18;
      
      public static const _SafeStr_11019:int = 19;
      
      public static const _SafeStr_11600:int = 20;
      
      public static const _SafeStr_11180:int = 22;
      
      public static const _SafeStr_10738:int = 23;
      
      public static const _SafeStr_10790:int = 24;
      
      public static const _SafeStr_10661:int = 25;
      
      public static const _SafeStr_11093:int = 26;
      
      public static const _SafeStr_11587:int = 27;
      
      public static const _SafeStr_11305:int = 28;
      
      public static const _SafeStr_11483:int = 29;
      
      public static const _SafeStr_11027:int = 100;
      
      public static const _SafeStr_11507:int = 101;
      
      public static const _SafeStr_10656:int = 102;
      
      public static const _SafeStr_10540:int = 103;
      
      public static const _SafeStr_11333:int = 104;
      
      public static const _SafeStr_11448:int = 105;
      
      public static const _SafeStr_11553:int = 106;
      
      public static const _SafeStr_10589:int = 107;
      
      public static const _SafeStr_11504:int = 108;
      
      public static const _SafeStr_11667:int = 109;
      
      public static const _SafeStr_10897:int = 110;
      
      public static const _SafeStr_10527:int = 111;
      
      public static const _SafeStr_10461:int = 112;
      
      public static const _SafeStr_11593:int = 113;
      
      public static const _SafeStr_10857:int = 114;
      
      public static const _SafeStr_10830:int = 115;
      
      public static const _SafeStr_10571:int = 116;
      
      public static const SOCKET_WRITE_EXCEPTION_1:int = 117;
      
      public static const SOCKET_WRITE_EXCEPTION_2:int = 118;
      
      public static const SOCKET_WRITE_EXCEPTION_3:int = 119;
      
      public static const _SafeStr_11064:int = 120;
      
      public static const _SafeStr_10762:int = 121;
      
      public static const _SafeStr_11135:int = 122;
      
      public static const _SafeStr_10519:int = 123;
      
      public static const _SafeStr_11581:int = 124;
      
      public static const _SafeStr_11244:int = 125;
      
      public static const _SafeStr_10995:int = 126;
      
      private static var _SafeStr_8193:Dictionary;
      
      public function _SafeCls_1707(param1:Function)
      {
         super(param1,_SafeCls_3893);
      }
      
      public static function resolveDisconnectedReasonLocalizationKey(param1:int) : String
      {
         switch(param1)
         {
            case -2:
               return "${disconnected.maintenance}";
            case 0:
               return "${disconnected.logged_out}";
            case 1:
               return "${disconnected.just_banned}";
            case 10:
               return "${disconnected.still_banned}";
            case 2:
            case 13:
            case 11:
            case 18:
               return "${disconnected.concurrent_login}";
            case 12:
            case 19:
               return "${disconnected.hotel_closed}";
            case 20:
               return "${disconnected.incorrect_password}";
            case 112:
               return "${disconnected.idle}";
            case 122:
               return "${disconnected.incompatible_client_version}";
            case 4:
            case 5:
            case 16:
            case 17:
            case 22:
            case 23:
            case 24:
            case 25:
            case 26:
            case 27:
            case 28:
            case 29:
            case 100:
            case 101:
            case 102:
            case 103:
            case 104:
            case 105:
            case 106:
            case 107:
            case 108:
            case 109:
            case 110:
            case 111:
            case 113:
            case 114:
            case 115:
            case 116:
            case 117:
            case 118:
            case 119:
            case 120:
            case 121:
            case 123:
            case 124:
            case 125:
            case 126:
               return "${disconnected.generic}";
            default:
               return "${disconnected.generic}";
         }
      }
      
      public function get reason() : int
      {
         return (this._SafeStr_4545 as _SafeCls_3893).reason;
      }
      
      public function get reasonString() : String
      {
         switch(reason)
         {
            case 1:
            case 10:
               return "banned";
            case 2:
               return "concurrentlogin";
            case 20:
               return "incorrectpassword";
            default:
               return "logout";
         }
      }
      
      public function getReasonName() : String
      {
         var _loc2_:XML = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         if(_SafeStr_8193 == null)
         {
            _SafeStr_8193 = new Dictionary();
            _loc2_ = describeType(_SafeCls_1707);
            for each(var _loc1_ in _loc2_.constant)
            {
               _loc3_ = _loc1_.@name;
               _loc4_ = _SafeCls_1707[_loc1_.@name];
               _SafeStr_8193[_loc4_] = _loc3_;
            }
         }
         return _SafeStr_8193[reason];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1707 = "_-OW"
 * @identifier _SafeCls_3893 = "_-C2j"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_4545 = "_-F2O"
 * @identifier _SafeStr_8193 = "_-F1Q"
 * @identifier _SafeStr_10402 = "_-bi"
 * @identifier _SafeStr_10461 = "_-N2U"
 * @identifier _SafeStr_10508 = "_-W2X"
 * @identifier _SafeStr_10519 = "_-L2i"
 * @identifier _SafeStr_10527 = "_-pu"
 * @identifier _SafeStr_10540 = "_-z1p"
 * @identifier _SafeStr_10571 = "_-I2c"
 * @identifier _SafeStr_10589 = "_-P1m"
 * @identifier _SafeStr_10656 = "_-J1L"
 * @identifier _SafeStr_10661 = "_-Q2z"
 * @identifier _SafeStr_10738 = "_-av"
 * @identifier _SafeStr_10762 = "_-P1e"
 * @identifier _SafeStr_10790 = "_-21j"
 * @identifier _SafeStr_10830 = "_-G1w"
 * @identifier _SafeStr_10857 = "_-n8"
 * @identifier _SafeStr_10880 = "_-E1D"
 * @identifier _SafeStr_10897 = "_-42R"
 * @identifier _SafeStr_10911 = "_-EM"
 * @identifier _SafeStr_10969 = "_-qP"
 * @identifier _SafeStr_10995 = "_-pn"
 * @identifier _SafeStr_11013 = "_-Bj"
 * @identifier _SafeStr_11019 = "_-J1m"
 * @identifier _SafeStr_11027 = "_-h17"
 * @identifier _SafeStr_11048 = "_-PM"
 * @identifier _SafeStr_11052 = "_-l1U"
 * @identifier _SafeStr_11062 = "_-72t"
 * @identifier _SafeStr_11064 = "_-NX"
 * @identifier _SafeStr_11072 = "_-W3"
 * @identifier _SafeStr_11093 = "_-95"
 * @identifier _SafeStr_11135 = "_-71B"
 * @identifier _SafeStr_11180 = "_-f1g"
 * @identifier _SafeStr_11244 = "_-ai"
 * @identifier _SafeStr_11296 = "_-hO"
 * @identifier _SafeStr_11305 = "_-K2K"
 * @identifier _SafeStr_11333 = "_-92D"
 * @identifier _SafeStr_11380 = "_-b1R"
 * @identifier _SafeStr_11448 = "_-sf"
 * @identifier _SafeStr_11458 = "_-IG"
 * @identifier _SafeStr_11466 = "_-o1q"
 * @identifier _SafeStr_11483 = "_-fB"
 * @identifier _SafeStr_11504 = "_-j10"
 * @identifier _SafeStr_11507 = "_-927"
 * @identifier _SafeStr_11553 = "_-YF"
 * @identifier _SafeStr_11581 = "_-g1x"
 * @identifier _SafeStr_11583 = "_-61f"
 * @identifier _SafeStr_11587 = "_-N2p"
 * @identifier _SafeStr_11593 = "_-Yl"
 * @identifier _SafeStr_11600 = "_-92j"
 * @identifier _SafeStr_11667 = "_-aP"
 * @identifier _SafeStr_11695 = "_-B27"
 */
