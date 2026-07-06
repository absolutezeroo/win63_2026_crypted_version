package _SafePkg_2557
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2593 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2593(param1:int, param2:int)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2593 = "_-em"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
