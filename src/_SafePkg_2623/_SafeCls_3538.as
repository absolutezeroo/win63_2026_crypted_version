package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3538 implements IMessageParser
   {
      
      public static const SUCCESS:int = 0;
      
      public static const _SafeStr_10272:int = 1;
      
      public static const _SafeStr_10385:int = 2;
      
      public static const _SafeStr_10315:int = 3;
      
      public static const _SafeStr_11286:int = 4;
      
      public static const _SafeStr_11294:int = 5;
      
      public static const _SafeStr_11609:int = 6;
      
      public static const _SafeStr_11009:int = 7;
      
      public static const _SafeStr_10775:int = 8;
      
      public static const _SafeStr_10451:int = 9;
      
      private var _SafeStr_7925:String;
      
      private var _SafeStr_6204:int;
      
      private var _SafeStr_6600:int;
      
      public function _SafeCls_3538()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7925 = null;
         _SafeStr_6204 = 0;
         _SafeStr_6600 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7925 = param1.readString();
         _SafeStr_6204 = param1.readInteger();
         _SafeStr_6600 = param1.readInteger();
         return true;
      }
      
      public function get trackId() : String
      {
         return _SafeStr_7925;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
      
      public function get points() : int
      {
         return _SafeStr_6600;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3538 = "_-42M"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_7925 = "_-ug"
 * @identifier _SafeStr_10272 = "_-P2U"
 * @identifier _SafeStr_10315 = "_-M0"
 * @identifier _SafeStr_10385 = "_-91S"
 * @identifier _SafeStr_10451 = "_-ZV"
 * @identifier _SafeStr_10775 = "_-21Q"
 * @identifier _SafeStr_11009 = "_-52D"
 * @identifier _SafeStr_11286 = "_-S1e"
 * @identifier _SafeStr_11294 = "_-QD"
 * @identifier _SafeStr_11609 = "_-715"
 */
