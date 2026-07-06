package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4217 implements IMessageParser
   {
      
      private var _talentTrack:_SafeCls_4409;
      
      public function _SafeCls_4217()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _talentTrack = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _talentTrack = new _SafeCls_4409();
         _talentTrack.parse(param1);
         return true;
      }
      
      public function getTalentTrack() : _SafeCls_4409
      {
         return _talentTrack;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4217 = "_-n1r"
 * @identifier _SafeCls_4409 = "_-X1"
 * @identifier _SafePkg_2740 = "_-q0"
 */
