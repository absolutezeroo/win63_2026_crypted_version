package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3108 implements IMessageComposer
   {
      
      private var _SafeStr_6226:int;
      
      public function _SafeCls_3108(param1:int)
      {
         super();
         _SafeStr_6226 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_6226];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3108 = "_-O2e"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_6226 = "_-E1N"
 */
