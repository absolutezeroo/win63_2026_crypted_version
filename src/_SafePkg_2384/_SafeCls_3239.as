package _SafePkg_2384
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3239 implements IMessageComposer, _SafeCls_47
   {
      
      public static const _SafeStr_11480:int = 0;
      
      public static const _SafeStr_11293:int = 1;
      
      public static const _SafeStr_11157:int = 3;
      
      public static const _SafeStr_11081:int = 4;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3239(param1:int, param2:String, param3:String)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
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
 * @identifier _SafeCls_3239 = "_-i1l"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_11081 = "_-01V"
 * @identifier _SafeStr_11157 = "_-Tf"
 * @identifier _SafeStr_11293 = "_-cd"
 * @identifier _SafeStr_11480 = "_-3L"
 */
