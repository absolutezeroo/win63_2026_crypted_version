package _SafePkg_2546
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2855 implements IMessageParser
   {
      
      private var _SafeStr_7378:int;
      
      private var _SafeStr_7116:int;
      
      public function _SafeCls_2855()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7378 = -1;
         _SafeStr_7116 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7378 = param1.readInteger();
         _SafeStr_7116 = param1.readInteger();
         return true;
      }
      
      public function get playerSilver() : int
      {
         return _SafeStr_7378;
      }
      
      public function get otherPlayerSilver() : int
      {
         return _SafeStr_7116;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2855 = "_-bC"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_7116 = "_-o1d"
 * @identifier _SafeStr_7378 = "_-317"
 */
