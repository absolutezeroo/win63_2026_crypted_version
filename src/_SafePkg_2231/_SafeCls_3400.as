package _SafePkg_2231
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3400 implements _SafeCls_47
   {
      
      public static const STATE_OPEN:int = 1;
      
      public static const _SafeStr_11241:int = 2;
      
      public static const _SafeStr_11459:int = 3;
      
      private var _SafeStr_8323:int;
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_9109:int;
      
      private var _SafeStr_8745:Number;
      
      private var _priority:int;
      
      private var _SafeStr_8776:int;
      
      private var _SafeStr_9079:int;
      
      private var _SafeStr_9043:String;
      
      private var _SafeStr_4673:int;
      
      private var _reportedUserName:String;
      
      private var _SafeStr_9451:int;
      
      private var _SafeStr_10128:String;
      
      private var _SafeStr_5626:String;
      
      private var _SafeStr_9501:int;
      
      private var _SafeStr_7380:Array;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_9528:Number;
      
      public function _SafeCls_3400(param1:int, param2:int, param3:int, param4:int, param5:Number, param6:int, param7:int, param8:int, param9:String, param10:int, param11:String, param12:int, param13:String, param14:String, param15:int, param16:Array)
      {
         super();
         _SafeStr_8323 = param1;
         _SafeStr_4597 = param2;
         _SafeStr_7619 = param3;
         _SafeStr_9109 = param4;
         _SafeStr_8745 = param5;
         _priority = param6;
         _SafeStr_8776 = param7;
         _SafeStr_9079 = param8;
         _SafeStr_9043 = param9;
         _SafeStr_4673 = param10;
         _reportedUserName = param11;
         _SafeStr_9451 = param12;
         _SafeStr_10128 = param13;
         _SafeStr_5626 = param14;
         _SafeStr_9501 = param15;
         _SafeStr_7380 = param16;
         _SafeStr_9528 = getTimer();
      }
      
      public function get issueId() : int
      {
         return _SafeStr_8323;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get reportedCategoryId() : int
      {
         return _SafeStr_9109;
      }
      
      public function get issueAgeInMilliseconds() : Number
      {
         return _SafeStr_8745;
      }
      
      public function get priority() : int
      {
         return _priority;
      }
      
      public function get groupingId() : int
      {
         return _SafeStr_8776;
      }
      
      public function get reporterUserId() : int
      {
         return _SafeStr_9079;
      }
      
      public function get reporterUserName() : String
      {
         return _SafeStr_9043;
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_4673;
      }
      
      public function get reportedUserName() : String
      {
         return _reportedUserName;
      }
      
      public function get pickerUserId() : int
      {
         return _SafeStr_9451;
      }
      
      public function get pickerUserName() : String
      {
         return _SafeStr_10128;
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function get chatRecordId() : int
      {
         return _SafeStr_9501;
      }
      
      public function get patterns() : Array
      {
         return _SafeStr_7380;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_7380)
         {
            _loc1_.dispose();
         }
         _SafeStr_7380 = [];
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function getOpenTime(param1:int) : String
      {
         var _loc7_:int = (_SafeStr_8745 + param1 - _SafeStr_9528) / 1000;
         var _loc5_:int = _loc7_ / 60;
         var _loc6_:int = _loc5_ % 60;
         var _loc4_:int = _loc5_ / 60;
         var _loc2_:String = (_loc6_ < 10 ? "0" : "") + _loc6_;
         var _loc3_:String = (_loc4_ < 10 ? "0" : "") + _loc4_;
         return _loc3_ + ":" + _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4673 = "_-F16"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7380 = "_-8R"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_8323 = "_-E1K"
 * @identifier _SafeStr_8745 = "_-8h"
 * @identifier _SafeStr_8776 = "_-31C"
 * @identifier _SafeStr_9043 = "_-c15"
 * @identifier _SafeStr_9079 = "_-kI"
 * @identifier _SafeStr_9109 = "_-K1T"
 * @identifier _SafeStr_9451 = "_-A1c"
 * @identifier _SafeStr_9501 = "_-P2O"
 * @identifier _SafeStr_9528 = "_-t1q"
 * @identifier _SafeStr_10128 = "_-62I"
 * @identifier _SafeStr_11241 = "_-D1N"
 * @identifier _SafeStr_11459 = "_-11X"
 */
