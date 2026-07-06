package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2811 implements IMessageComposer
   {
      
      private var _SafeStr_8144:int;
      
      public function _SafeCls_2811(param1:int)
      {
         super();
         _SafeStr_8144 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_8144];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2811 = "_-a14"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_8144 = "_-HP"
 */
