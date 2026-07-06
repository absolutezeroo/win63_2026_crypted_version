package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4448 implements IMessageParser
   {
      
      private var _roomBeforeGame:int;
      
      public function _SafeCls_4448()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _roomBeforeGame = param1.readInteger();
         return true;
      }
      
      public function get roomBeforeGame() : int
      {
         return _roomBeforeGame;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4448 = "_-6F"
 * @identifier _SafePkg_2265 = "_-nu"
 */
