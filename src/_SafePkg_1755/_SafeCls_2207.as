package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2207 implements IMessageParser
   {
      
      private var _errorCode:int;
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_5626:String;
      
      public function _SafeCls_2207()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._errorCode = param1.readInteger();
         this._SafeStr_5971 = param1.readInteger();
         this._SafeStr_5626 = param1.readString();
         return true;
      }
      
      public function get errorCode() : int
      {
         return this._errorCode;
      }
      
      public function get userId() : int
      {
         return this._SafeStr_5971;
      }
      
      public function get message() : String
      {
         return this._SafeStr_5626;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2207 = "_-g1T"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_5971 = "_-E11"
 */
