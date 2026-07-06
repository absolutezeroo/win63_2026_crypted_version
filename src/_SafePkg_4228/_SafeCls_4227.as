package _SafePkg_4228
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameStatusData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4227 implements IMessageParser
   {
      
      private var _status:GameStatusData;
      
      public function _SafeCls_4227()
      {
         super();
      }
      
      public function get status() : GameStatusData
      {
         return _status;
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _status = new GameStatusData(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4227 = "_-2t"
 * @identifier _SafePkg_4228 = "_-4O"
 */
