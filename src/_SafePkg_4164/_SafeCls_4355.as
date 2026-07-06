package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4355 implements IMessageParser
   {
      
      private var _SafeStr_8930:GameLobbyData;
      
      public function _SafeCls_4355()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8930 = new GameLobbyData(param1);
         return true;
      }
      
      public function get gameLobbyData() : GameLobbyData
      {
         return _SafeStr_8930;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4355 = "_-T2i"
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_8930 = "_-v1G"
 */
