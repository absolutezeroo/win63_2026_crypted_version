package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4325 implements IMessageParser
   {
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_5184:String;
      
      public function _SafeCls_4325()
      {
         super();
      }
      
      public function get itemId() : int
      {
         return _SafeStr_7108;
      }
      
      public function get location() : String
      {
         return _SafeStr_5184;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7108 = -1;
         _SafeStr_5184 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7108 = param1.readInteger();
         _SafeStr_5184 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4325 = "_-E1g"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_7108 = "_-Q9"
 */
