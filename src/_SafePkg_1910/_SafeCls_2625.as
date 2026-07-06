package _SafePkg_1910
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2625 implements IMessageComposer
   {
      
      private var _SafeStr_7746:int;
      
      public function _SafeCls_2625(param1:int)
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
 * @identifier _SafeCls_2625 = "_-EG"
 * @identifier _SafePkg_1910 = "_-s1N"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
