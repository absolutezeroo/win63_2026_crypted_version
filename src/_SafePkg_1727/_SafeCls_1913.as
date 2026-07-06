package _SafePkg_1727
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1913 implements IMessageComposer
   {
      
      private var _SafeStr_7252:int;
      
      private var _SafeStr_9715:int;
      
      public function _SafeCls_1913(param1:int, param2:int)
      {
         super();
         _SafeStr_7252 = param1;
         _SafeStr_9715 = param2;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_7252,_SafeStr_9715];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1913 = "_-82g"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafeStr_7252 = "_-qx"
 * @identifier _SafeStr_9715 = "_-cS"
 */
