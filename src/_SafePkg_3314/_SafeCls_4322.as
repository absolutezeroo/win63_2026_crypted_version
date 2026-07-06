package _SafePkg_3314
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4322 implements IMessageParser
   {
      
      private var _schedulingStr:String;
      
      private var _code:String;
      
      public function _SafeCls_4322()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _schedulingStr = param1.readString();
         _code = param1.readString();
         return true;
      }
      
      public function get schedulingStr() : String
      {
         return _schedulingStr;
      }
      
      public function get code() : String
      {
         return _code;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4322 = "_-7L"
 * @identifier _SafePkg_3314 = "_-y1m"
 */
