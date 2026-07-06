package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3124 implements IMessageComposer
   {
      
      private var _SafeStr_5971:int;
      
      public function _SafeCls_3124(param1:int)
      {
         super();
         _SafeStr_5971 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_5971];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3124 = "_-Q1U"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafeStr_5971 = "_-E11"
 */
