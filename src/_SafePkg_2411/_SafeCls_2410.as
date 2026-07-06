package _SafePkg_2411
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2410
   {
      
      public static const _SafeStr_11568:int = 0;
      
      private var _SafeStr_8123:int;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_7966:int;
      
      private var _SafeStr_4597:int;
      
      public function _SafeCls_2410(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8123 = param1.readInteger();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_5053 = param1.readString();
         _SafeStr_7966 = param1.readInteger();
         _SafeStr_4597 = param1.readInteger();
      }
      
      public function dispose() : void
      {
         _SafeStr_8123 = 0;
         _SafeStr_6012 = 0;
         _SafeStr_5053 = "";
         _SafeStr_7966 = 0;
      }
      
      public function get achievementId() : int
      {
         return _SafeStr_8123;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get requiredLevel() : int
      {
         return _SafeStr_7966;
      }
      
      public function get enabled() : Boolean
      {
         return _SafeStr_4597 == 0;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2410 = "_-qM"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7966 = "_-ZF"
 * @identifier _SafeStr_8123 = "_-VT"
 * @identifier _SafeStr_11568 = "_-X1t"
 */
