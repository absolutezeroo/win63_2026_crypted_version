package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4203 implements IMessageParser
   {
      
      private var _SafeStr_7256:Boolean;
      
      public function _SafeCls_4203()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7256 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7256 = param1.readBoolean();
         return true;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4203 = "_-H11"
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_7256 = "_-xp"
 */
