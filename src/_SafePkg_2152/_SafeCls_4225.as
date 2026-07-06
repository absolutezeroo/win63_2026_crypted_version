package _SafePkg_2152
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4225 implements IMessageParser
   {
      
      private var _isOpen:Boolean;
      
      private var _SafeStr_7959:int;
      
      public function _SafeCls_4225()
      {
         super();
      }
      
      public function get isOpen() : Boolean
      {
         return _isOpen;
      }
      
      public function get minutesUntilChange() : int
      {
         return _SafeStr_7959;
      }
      
      public function flush() : Boolean
      {
         _isOpen = false;
         _SafeStr_7959 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _isOpen = param1.readInteger() > 0;
         _SafeStr_7959 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4225 = "_-Z2h"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_7959 = "_-uf"
 */
