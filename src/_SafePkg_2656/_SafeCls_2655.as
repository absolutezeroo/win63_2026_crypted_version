package _SafePkg_2656
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2655 implements IMessageParser
   {
      
      private var _SafeStr_7891:TreasureHuntWinnerInfo;
      
      public function _SafeCls_2655()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7891 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7891 = new TreasureHuntWinnerInfo(param1);
         return true;
      }
      
      public function get winnerInfo() : TreasureHuntWinnerInfo
      {
         return _SafeStr_7891;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2655 = "_-rt"
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafeStr_7891 = "_-Kh"
 */
