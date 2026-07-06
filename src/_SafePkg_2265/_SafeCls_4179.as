package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2PlayerData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4179 implements IMessageParser
   {
      
      private var _SafeStr_4735:Game2PlayerData;
      
      public function _SafeCls_4179()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_SafeStr_4735)
         {
            _SafeStr_4735.dispose();
            _SafeStr_4735 = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4735 = new Game2PlayerData();
         _SafeStr_4735.parse(param1);
         return true;
      }
      
      public function get player() : Game2PlayerData
      {
         return _SafeStr_4735;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4179 = "_-026"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_4735 = "_-3l"
 */
