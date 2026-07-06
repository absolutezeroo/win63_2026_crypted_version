package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3002 implements IMessageParser
   {
      
      private var _SafeStr_7876:int;
      
      private var _SafeStr_5912:Array;
      
      private var _SafeStr_7917:int;
      
      public function _SafeCls_3002()
      {
         super();
         _SafeStr_5912 = [];
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7876 = -1;
         _SafeStr_5912 = [];
         _SafeStr_7917 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7876 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5912.push(param1.readShort());
            _loc3_++;
         }
         _SafeStr_7917 = param1.readInteger();
         return true;
      }
      
      public function get accountId() : int
      {
         return _SafeStr_7876;
      }
      
      public function get suggestedLoginActions() : Array
      {
         return _SafeStr_5912;
      }
      
      public function get identityId() : int
      {
         return _SafeStr_7917;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3002 = "_-W23"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_5912 = "_-ul"
 * @identifier _SafeStr_7876 = "_-Y1n"
 * @identifier _SafeStr_7917 = "_-V1b"
 */
