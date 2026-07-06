package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3857 implements IMessageParser
   {
      
      public static const _SafeStr_10964:int = 1;
      
      public static const _SafeStr_11055:int = 2;
      
      public static const _SafeStr_11653:int = 3;
      
      public static const _SafeStr_11649:int = 4;
      
      public static const _SafeStr_10648:int = 5;
      
      public static const _SafeStr_10988:int = 6;
      
      public static const _SafeStr_11669:int = 7;
      
      public static const _SafeStr_11562:int = 8;
      
      public static const _SafeStr_11375:int = 9;
      
      public static const _SafeStr_11216:int = 10;
      
      public static const _SafeStr_10803:int = 11;
      
      public static const _SafeStr_11688:int = 12;
      
      public static const _SafeStr_11154:int = 13;
      
      public static const _SafeStr_10464:int = 16;
      
      private var _SafeStr_6722:int;
      
      private var _errorCode:int;
      
      private var _SafeStr_5954:String;
      
      public function _SafeCls_3857()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         _errorCode = param1.readInteger();
         _SafeStr_5954 = param1.readString();
         return true;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
      
      public function get info() : String
      {
         return _SafeStr_5954;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3857 = "_-92z"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_5954 = "_-ig"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_10464 = "_-80"
 * @identifier _SafeStr_10648 = "_-71l"
 * @identifier _SafeStr_10803 = "_-32G"
 * @identifier _SafeStr_10964 = "_-G2l"
 * @identifier _SafeStr_10988 = "_-oq"
 * @identifier _SafeStr_11055 = "_-RF"
 * @identifier _SafeStr_11154 = "_-Rk"
 * @identifier _SafeStr_11216 = "_-I2L"
 * @identifier _SafeStr_11375 = "_-L20"
 * @identifier _SafeStr_11562 = "_-cV"
 * @identifier _SafeStr_11649 = "_-ib"
 * @identifier _SafeStr_11653 = "_-IU"
 * @identifier _SafeStr_11669 = "_-51M"
 * @identifier _SafeStr_11688 = "_-ZC"
 */
