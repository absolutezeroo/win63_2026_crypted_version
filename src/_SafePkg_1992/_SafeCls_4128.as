package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4128
   {
      
      private var _SafeStr_9875:int;
      
      private var _SafeStr_9820:int;
      
      private var _SafeStr_4673:int;
      
      private var _SafeStr_9501:int;
      
      private var _SafeStr_8094:_SafeCls_4395;
      
      public function _SafeCls_4128(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9875 = param1.readInteger();
         _SafeStr_9820 = param1.readInteger();
         _SafeStr_4673 = param1.readInteger();
         _SafeStr_9501 = param1.readInteger();
         _SafeStr_8094 = new _SafeCls_4395(param1);
      }
      
      public function get callId() : int
      {
         return _SafeStr_9875;
      }
      
      public function get callerUserId() : int
      {
         return _SafeStr_9820;
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_4673;
      }
      
      public function get chatRecordId() : int
      {
         return _SafeStr_9501;
      }
      
      public function get chatRecord() : _SafeCls_4395
      {
         return _SafeStr_8094;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4128 = "_-z3"
 * @identifier _SafeCls_4395 = "_-H5"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_4673 = "_-F16"
 * @identifier _SafeStr_8094 = "_-UR"
 * @identifier _SafeStr_9501 = "_-P2O"
 * @identifier _SafeStr_9820 = "_-31U"
 * @identifier _SafeStr_9875 = "_-D2q"
 */
