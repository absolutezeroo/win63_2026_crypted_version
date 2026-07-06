package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2851 implements IMessageComposer
   {
      
      private var _SafeStr_7746:int;
      
      public function _SafeCls_2851(param1:int)
      {
         super();
         _SafeStr_7746 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7746];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2851 = "_-R1T"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
