package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4093
   {
      
      private var _SafeStr_9133:String;
      
      private var _SafeStr_8154:int;
      
      public function _SafeCls_4093(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_9133 = param1.readString();
         _SafeStr_8154 = param1.readInteger();
      }
      
      public function get tagName() : String
      {
         return _SafeStr_9133;
      }
      
      public function get userCount() : int
      {
         return _SafeStr_8154;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4093 = "_-Lr"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_8154 = "_-91V"
 * @identifier _SafeStr_9133 = "_-F1B"
 */
