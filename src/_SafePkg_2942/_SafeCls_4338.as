package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4338 implements IMessageParser
   {
      
      private var _SafeStr_6628:int;
      
      private var _SafeStr_7819:int;
      
      public function _SafeCls_4338()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6628 = param1.readInteger();
         _SafeStr_7819 = param1.readInteger();
         return true;
      }
      
      public function get furniId() : int
      {
         return _SafeStr_6628;
      }
      
      public function get commandId() : int
      {
         return _SafeStr_7819;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4338 = "_-S2M"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_7819 = "_-B2E"
 */
