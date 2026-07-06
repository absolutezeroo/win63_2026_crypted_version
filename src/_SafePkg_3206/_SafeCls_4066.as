package _SafePkg_3206
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4066 implements IMessageParser
   {
      
      private var _SafeStr_9517:String;
      
      private var _SafeStr_9565:Boolean;
      
      public function _SafeCls_4066()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9517 = param1.readString();
         _SafeStr_9565 = param1.readBoolean();
         return true;
      }
      
      public function get requestCode() : String
      {
         return _SafeStr_9517;
      }
      
      public function get fulfilled() : Boolean
      {
         return _SafeStr_9565;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4066 = "_-H2V"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafeStr_9517 = "_-A6"
 * @identifier _SafeStr_9565 = "_-21w"
 */
