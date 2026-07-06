package _SafePkg_2933
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3929 implements IMessageParser
   {
      
      private var _SafeStr_7982:Boolean;
      
      private var _SafeStr_8201:int;
      
      public function _SafeCls_3929()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7982 = false;
         _SafeStr_8201 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7982 = param1.readBoolean();
         _SafeStr_8201 = param1.readInteger();
         return true;
      }
      
      public function get added() : Boolean
      {
         return _SafeStr_7982;
      }
      
      public function get styleId() : int
      {
         return _SafeStr_8201;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3929 = "_-029"
 * @identifier _SafePkg_2933 = "_-L1G"
 * @identifier _SafeStr_7982 = "_-O1o"
 * @identifier _SafeStr_8201 = "_-jf"
 */
