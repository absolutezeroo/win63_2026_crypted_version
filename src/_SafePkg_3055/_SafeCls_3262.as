package _SafePkg_3055
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3262 implements IMessageParser
   {
      
      private var _stuffId:int;
      
      private var _SafeStr_8123:int;
      
      private var _SafeStr_8084:String;
      
      private var _SafeStr_7808:int;
      
      private var _SafeStr_7843:int;
      
      private var _endTime:int;
      
      public function _SafeCls_3262()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _stuffId = -1;
         _SafeStr_8123 = 0;
         _SafeStr_8084 = "";
         _SafeStr_7808 = 0;
         _SafeStr_7843 = 0;
         _endTime = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _stuffId = param1.readInteger();
         _SafeStr_8123 = param1.readInteger();
         _SafeStr_8084 = param1.readString();
         _SafeStr_7808 = param1.readInteger();
         _SafeStr_7843 = param1.readInteger();
         _endTime = param1.readInteger();
         return true;
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get achievementId() : int
      {
         return _SafeStr_8123;
      }
      
      public function get requiredLevelBadgeCode() : String
      {
         return _SafeStr_8084;
      }
      
      public function get userProgress() : int
      {
         return _SafeStr_7808;
      }
      
      public function get totalProgress() : int
      {
         return _SafeStr_7843;
      }
      
      public function get endTime() : int
      {
         return _endTime;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3262 = "_-w1t"
 * @identifier _SafePkg_3055 = "_-G1W"
 * @identifier _SafeStr_7808 = "_-ei"
 * @identifier _SafeStr_7843 = "_-F2c"
 * @identifier _SafeStr_8084 = "_-BL"
 * @identifier _SafeStr_8123 = "_-VT"
 */
