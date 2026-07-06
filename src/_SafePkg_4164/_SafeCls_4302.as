package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4302 implements IMessageParser
   {
      
      private var _SafeStr_7890:GameLobbyData;
      
      public function _SafeCls_4302()
      {
         super();
      }
      
      public function get lobbyData() : GameLobbyData
      {
         return _SafeStr_7890;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7890 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7890 = new GameLobbyData(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4302 = "_-Yn"
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_7890 = "_-J1U"
 */
