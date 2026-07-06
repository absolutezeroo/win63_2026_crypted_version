package _SafePkg_1804
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2616 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2616(param1:int)
      {
         super();
         _SafeStr_4642.push(param1);
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2616 = "_-R1l"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
