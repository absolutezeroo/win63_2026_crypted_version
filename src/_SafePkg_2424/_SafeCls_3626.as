package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3626 implements IMessageComposer
   {
      
      private var _SafeStr_7860:String;
      
      public function _SafeCls_3626(param1:String)
      {
         super();
         _SafeStr_7860 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7860];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3626 = "_-Z6"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafeStr_7860 = "_-i6"
 */
