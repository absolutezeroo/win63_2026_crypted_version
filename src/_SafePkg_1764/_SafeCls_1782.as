package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1782
   {
      
      private var _SafeStr_5658:int;
      
      private var _errorCode:int;
      
      public function _SafeCls_1782(param1:IMessageDataWrapper)
      {
         super();
         this._SafeStr_5658 = param1.readInteger();
         this._errorCode = param1.readInteger();
      }
      
      public function get senderId() : int
      {
         return this._SafeStr_5658;
      }
      
      public function get errorCode() : int
      {
         return this._errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1782 = "_-VH"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_5658 = "_-E1q"
 */
