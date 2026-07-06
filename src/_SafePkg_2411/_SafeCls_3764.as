package _SafePkg_2411
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3764
   {
      
      public static const _SafeStr_11546:int = -1;
      
      public static const _SafeStr_10883:int = 0;
      
      public static const _SafeStr_10610:int = 1;
      
      public static const _SafeStr_10772:int = 2;
      
      private var _SafeStr_8123:int;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_7882:int;
      
      private var _SafeStr_8514:int;
      
      private var _SafeStr_9671:int;
      
      private var _SafeStr_9360:int;
      
      private var _SafeStr_7649:int;
      
      private var _SafeStr_8366:Boolean;
      
      private var _SafeStr_4689:String;
      
      private var _SafeStr_10110:String;
      
      private var _SafeStr_9758:int;
      
      private var _SafeStr_9199:int;
      
      private var _SafeStr_4597:int;
      
      private var _code:String;
      
      public function _SafeCls_3764(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8123 = param1.readInteger();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_5053 = param1.readString();
         _SafeStr_7882 = param1.readInteger();
         _SafeStr_8514 = Math.max(1,param1.readInteger());
         _SafeStr_9671 = param1.readInteger();
         _SafeStr_9360 = param1.readInteger();
         _SafeStr_7649 = param1.readInteger();
         _SafeStr_8366 = param1.readBoolean();
         _SafeStr_4689 = param1.readString();
         _SafeStr_10110 = param1.readString();
         _SafeStr_9758 = param1.readInteger();
         _SafeStr_9199 = param1.readInteger();
         _SafeStr_4597 = param1.readShort();
         var _loc2_:String = _SafeStr_5053;
         if(_loc2_.indexOf("ACH_") == 0)
         {
            _loc2_ = _loc2_.substr(4);
         }
         while(_loc2_.length > 0 && "0123456789".indexOf(_loc2_.charAt(_loc2_.length - 1)) != -1)
         {
            _loc2_ = _loc2_.substr(0,_loc2_.length - 1);
         }
         _code = _loc2_;
      }
      
      public function get achievementId() : int
      {
         return _SafeStr_8123;
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get scoreAtStartOfLevel() : int
      {
         return _SafeStr_7882;
      }
      
      public function get scoreLimit() : int
      {
         return _SafeStr_8514 - _SafeStr_7882;
      }
      
      public function get levelRewardPoints() : int
      {
         return _SafeStr_9671;
      }
      
      public function get levelRewardPointType() : int
      {
         return _SafeStr_9360;
      }
      
      public function get currentPoints() : int
      {
         return _SafeStr_7649 - _SafeStr_7882;
      }
      
      public function get finalLevel() : Boolean
      {
         return _SafeStr_8366;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
      
      public function get subCategory() : String
      {
         return _SafeStr_10110;
      }
      
      public function get levelCount() : int
      {
         return _SafeStr_9758;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get code() : String
      {
         return _code;
      }
      
      public function set category(param1:String) : void
      {
         _SafeStr_4689 = param1;
      }
      
      public function get firstLevelAchieved() : Boolean
      {
         return _SafeStr_6012 > 1 || _SafeStr_8366;
      }
      
      public function setMaxProgress() : void
      {
         _SafeStr_7649 = _SafeStr_8514;
      }
      
      public function get displayMethod() : int
      {
         return _SafeStr_9199;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3764 = "_-52l"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7649 = "_-72p"
 * @identifier _SafeStr_7882 = "_-i1Z"
 * @identifier _SafeStr_8123 = "_-VT"
 * @identifier _SafeStr_8366 = "_-e1o"
 * @identifier _SafeStr_8514 = "_-EP"
 * @identifier _SafeStr_9199 = "_-02I"
 * @identifier _SafeStr_9360 = "_-zI"
 * @identifier _SafeStr_9671 = "_-P1L"
 * @identifier _SafeStr_9758 = "_-x1"
 * @identifier _SafeStr_10110 = "_-CS"
 * @identifier _SafeStr_10610 = "_-lS"
 * @identifier _SafeStr_10772 = "_-712"
 * @identifier _SafeStr_10883 = "_-zB"
 * @identifier _SafeStr_11546 = "_-lM"
 */
