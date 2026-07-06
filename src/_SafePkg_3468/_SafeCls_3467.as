package _SafePkg_3468
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3467 implements IMessageParser
   {
      
      private var _SafeStr_8286:int;
      
      private var _SafeStr_5699:Boolean;
      
      public function _SafeCls_3467()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8286 = param1.readByte();
         _SafeStr_5699 = param1.readBoolean();
         return true;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get rewardCategory() : int
      {
         return _SafeStr_8286;
      }
      
      public function get result() : Boolean
      {
         return _SafeStr_5699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3467 = "_-f1Y"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_8286 = "_-JD"
 */
