package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3417 implements IMessageParser
   {
      
      private var _SafeStr_10190:int;
      
      private var _SafeStr_9105:Boolean;
      
      public function _SafeCls_3417()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10190 = param1.readInteger();
         this._SafeStr_9105 = param1.readBoolean();
         return true;
      }
      
      public function get rating() : int
      {
         return _SafeStr_10190;
      }
      
      public function get canRate() : Boolean
      {
         return _SafeStr_9105;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3417 = "_-Q1K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_9105 = "_-61E"
 * @identifier _SafeStr_10190 = "_-qy"
 */
