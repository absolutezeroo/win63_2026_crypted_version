package _SafePkg_2439
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3919 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3919(param1:int, param2:int, param3:Boolean, param4:Boolean)
      {
         super();
         this._SafeStr_4642 = [param1,param2,param4,param3];
      }
      
      public function getMessageArray() : Array
      {
         return this._SafeStr_4642;
      }
      
      public function dispose() : void
      {
         this._SafeStr_4642 = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      public function unwatch(param1:String) : void
      {
         super.unwatch(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3919 = "_-21U"
 * @identifier _SafePkg_2439 = "_-82k"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
