package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2551
   {
      
      private var _SafeStr_7794:int;
      
      private var _SafeStr_9248:int;
      
      private var _SafeStr_6812:int;
      
      public function _SafeCls_2551(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7794 = param1.readInteger();
         _SafeStr_9248 = param1.readInteger();
         _SafeStr_6812 = param1.readInteger();
      }
      
      public function get partId() : int
      {
         return _SafeStr_7794;
      }
      
      public function get colorId() : int
      {
         return _SafeStr_9248;
      }
      
      public function get position() : int
      {
         return _SafeStr_6812;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2551 = "_-s1m"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_6812 = "_-Jo"
 * @identifier _SafeStr_7794 = "_-CG"
 * @identifier _SafeStr_9248 = "_-W1M"
 */
