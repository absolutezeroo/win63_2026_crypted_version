package _SafePkg_2413
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2763 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2763(param1:String)
      {
         super();
         _SafeStr_4642.push(param1);
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = [];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2763 = "_-D1R"
 * @identifier _SafePkg_2413 = "_-y1E"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
