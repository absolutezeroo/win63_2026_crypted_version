package _SafePkg_4164
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyPlayerData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4412 implements IMessageParser
   {
      
      private var _SafeStr_10126:GameLobbyPlayerData;
      
      private var _SafeStr_9303:Boolean;
      
      public function _SafeCls_4412()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_10126 = new GameLobbyPlayerData(param1);
         _SafeStr_9303 = param1.readBoolean();
         return true;
      }
      
      public function get user() : GameLobbyPlayerData
      {
         return _SafeStr_10126;
      }
      
      public function get wasTeamSwitched() : Boolean
      {
         return _SafeStr_9303;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4412 = "_-32I"
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafeStr_9303 = "_-nT"
 * @identifier _SafeStr_10126 = "_-u1D"
 */
