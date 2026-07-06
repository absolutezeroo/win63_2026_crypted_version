package _SafePkg_3055
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3054 implements IMessageParser
   {
      
      private var _stuffCode:String;
      
      private var _badgeCode:String;
      
      public function _SafeCls_3054()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _stuffCode = "";
         _badgeCode = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _stuffCode = param1.readString();
         _badgeCode = param1.readString();
         return true;
      }
      
      public function get stuffCode() : String
      {
         return _stuffCode;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3054 = "_-92R"
 * @identifier _SafePkg_3055 = "_-G1W"
 */
