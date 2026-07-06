package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3059 implements IMessageParser
   {
      
      private var _typeCode:int = -1;
      
      private var _SafeStr_7521:String;
      
      private var _SafeStr_5626:String;
      
      public function _SafeCls_3059()
      {
         super();
      }
      
      public function get typeCode() : int
      {
         return _typeCode;
      }
      
      public function get avatarId() : String
      {
         return _SafeStr_7521;
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7521 = param1.readString();
         _typeCode = param1.readInteger();
         _SafeStr_5626 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3059 = "_-8H"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_7521 = "_-x1q"
 */
