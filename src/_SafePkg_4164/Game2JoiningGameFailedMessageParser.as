package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class Game2JoiningGameFailedMessageParser implements IMessageParser
   {
      
      public static const _SafeStr_11422:int = 1;
      
      public static const _SafeStr_11238:int = 2;
      
      public static const _SafeStr_11326:int = 3;
      
      public static const _SafeStr_10854:int = 4;
      
      public static const _SafeStr_11091:int = 5;
      
      public static const _SafeStr_11742:int = 6;
      
      public static const _SafeStr_10845:int = 7;
      
      public static const _SafeStr_10946:int = 8;
      
      private var _SafeStr_7389:int;
      
      public function Game2JoiningGameFailedMessageParser()
      {
         super();
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_10845 = "_-n1s"
 * @identifier _SafeStr_10854 = "_-b1T"
 * @identifier _SafeStr_10946 = "_-Z21"
 * @identifier _SafeStr_11091 = "_-Q2v"
 * @identifier _SafeStr_11238 = "_-K15"
 * @identifier _SafeStr_11326 = "_-Hg"
 * @identifier _SafeStr_11422 = "_-K1z"
 * @identifier _SafeStr_11742 = "_-A23"
 */
