package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2723 implements IMessageParser
   {
      
      private var _SafeStr_9046:Boolean;
      
      public function _SafeCls_2723()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9046 = param1.readBoolean();
         return true;
      }
      
      public function get allMuted() : Boolean
      {
         return _SafeStr_9046;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2723 = "_-xz"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_9046 = "_-DO"
 */
