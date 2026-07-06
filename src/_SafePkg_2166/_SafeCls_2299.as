package _SafePkg_2166
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2299 implements IMessageParser
   {
      
      private var _SafeStr_7666:int = -1;
      
      private var _SafeStr_8176:int = 0;
      
      public function _SafeCls_2299()
      {
         super();
      }
      
      public function get recyclerFinishedStatus() : int
      {
         return _SafeStr_7666;
      }
      
      public function get prizeId() : int
      {
         return _SafeStr_8176;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7666 = -1;
         _SafeStr_8176 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7666 = param1.readInteger();
         _SafeStr_8176 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2299 = "_-92h"
 * @identifier _SafePkg_2166 = "_-6a"
 * @identifier _SafeStr_7666 = "_-pg"
 * @identifier _SafeStr_8176 = "_-xG"
 */
