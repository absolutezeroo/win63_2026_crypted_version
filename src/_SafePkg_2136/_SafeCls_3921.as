package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3921 implements IMessageComposer
   {
      
      private var _SafeStr_7746:int;
      
      public function _SafeCls_3921(param1:int)
      {
         super();
         _SafeStr_7746 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7746];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3921 = "_-z1q"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
