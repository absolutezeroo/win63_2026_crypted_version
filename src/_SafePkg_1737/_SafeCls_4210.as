package _SafePkg_1737
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4210 implements IMessageParser
   {
      
      private var _SafeStr_8064:String;
      
      private var _SafeStr_5613:int;
      
      public function _SafeCls_4210()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8064 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8064 = param1.readString();
         _SafeStr_5613 = param1.readInteger();
         return true;
      }
      
      public function get contentType() : String
      {
         return _SafeStr_8064;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4210 = "_-B1w"
 * @identifier _SafePkg_1737 = "_-82O"
 * @identifier _SafeStr_5613 = "_-P2z"
 * @identifier _SafeStr_8064 = "_-RD"
 */
