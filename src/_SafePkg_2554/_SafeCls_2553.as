package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2553 implements IMessageParser
   {
      
      private var _SafeStr_7864:int;
      
      private var _SafeStr_5699:int;
      
      public function _SafeCls_2553()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7864 = 0;
         _SafeStr_5699 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7864 = param1.readInteger();
         _SafeStr_5699 = param1.readInteger();
         return true;
      }
      
      public function get breedingNestStuffId() : int
      {
         return _SafeStr_7864;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2553 = "_-52h"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_7864 = "_-In"
 */
