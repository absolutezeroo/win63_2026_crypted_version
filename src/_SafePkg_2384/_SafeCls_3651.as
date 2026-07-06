package _SafePkg_2384
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3651 implements IMessageComposer, _SafeCls_47
   {
      
      public static const _SafeStr_6946:int = -1;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3651(param1:int, param2:String, param3:int, param4:int, param5:int)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
         this._SafeStr_4642.push(param4);
         if(param5 != -1)
         {
            this._SafeStr_4642.push(param5);
         }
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
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3651 = "_-hJ"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_6946 = "_-vq"
 */
