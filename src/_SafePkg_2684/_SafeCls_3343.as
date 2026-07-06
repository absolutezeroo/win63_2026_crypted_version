package _SafePkg_2684
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3343 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3343(param1:String, param2:int)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3343 = "_-21L"
 * @identifier _SafePkg_2684 = "_-12i"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
