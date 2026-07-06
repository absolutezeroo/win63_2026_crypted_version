package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3169 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4556:Array = [];
      
      private var _disposed:Boolean = false;
      
      public function _SafeCls_3169(param1:Boolean, param2:Boolean, param3:Boolean, param4:Boolean)
      {
         super();
         _SafeStr_4556 = [param1,param2,param3,param4];
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3169 = "_-J2P"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
