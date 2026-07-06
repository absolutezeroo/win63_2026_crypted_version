package _SafePkg_4228
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.FullGameStatusData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4363 implements IMessageParser
   {
      
      private var _SafeStr_9882:FullGameStatusData;
      
      public function _SafeCls_4363()
      {
         super();
      }
      
      public function get fullStatus() : FullGameStatusData
      {
         return _SafeStr_9882;
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9882 = new FullGameStatusData(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4363 = "_-D8"
 * @identifier _SafePkg_4228 = "_-4O"
 * @identifier _SafeStr_9882 = "_-eU"
 */
