package _SafePkg_4447
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4446 implements IMessageParser
   {
      
      private var _SafeStr_7865:String = "";
      
      private var _SafeStr_6722:int = 0;
      
      public function _SafeCls_4446()
      {
         super();
      }
      
      public function get roomType() : String
      {
         return _SafeStr_7865;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7865 = "";
         _SafeStr_6722 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7865 = param1.readString();
         _SafeStr_6722 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4446 = "_-B6"
 * @identifier _SafePkg_4447 = "_-Z1q"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7865 = "_-f5"
 */
