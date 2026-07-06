package _SafePkg_2401
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4437 implements IMessageParser
   {
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_7819:int;
      
      private var _SafeStr_4556:String;
      
      public function _SafeCls_4437()
      {
         super();
      }
      
      public function get botId() : int
      {
         return _SafeStr_6226;
      }
      
      public function get commandId() : int
      {
         return _SafeStr_7819;
      }
      
      public function get data() : String
      {
         return _SafeStr_4556;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6226 = -1;
         _SafeStr_7819 = -1;
         _SafeStr_4556 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6226 = param1.readInteger();
         _SafeStr_7819 = param1.readInteger();
         _SafeStr_4556 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4437 = "_-eH"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_6226 = "_-E1N"
 * @identifier _SafeStr_7819 = "_-B2E"
 */
