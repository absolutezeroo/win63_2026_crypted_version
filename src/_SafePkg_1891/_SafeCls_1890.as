package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1890 implements IMessageParser
   {
      
      private var _SafeStr_7616:int;
      
      private var _SafeStr_4872:int;
      
      private var _newName:String;
      
      public function _SafeCls_1890()
      {
         super();
      }
      
      public function get webId() : int
      {
         return _SafeStr_7616;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get newName() : String
      {
         return _newName;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7616 = -1;
         _SafeStr_4872 = -1;
         _newName = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7616 = param1.readInteger();
         _SafeStr_4872 = param1.readInteger();
         _newName = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1890 = "_-D2w"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7616 = "_-Y1L"
 */
