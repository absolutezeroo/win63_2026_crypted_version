package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2291 implements IMessageParser
   {
      
      private var _errorCode:int;
      
      private var _SafeStr_8876:Array;
      
      public function _SafeCls_2291()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         this._SafeStr_8876 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this._errorCode = param1.readInteger();
         if(this._errorCode == 1)
         {
            _loc2_ = param1.readInteger();
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               this._SafeStr_8876.push(param1.readInteger());
               _loc3_++;
            }
         }
         return true;
      }
      
      public function get errorCode() : int
      {
         return this._errorCode;
      }
      
      public function get failedRecipients() : Array
      {
         return this._SafeStr_8876;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2291 = "_-GM"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_8876 = "_-zr"
 */
