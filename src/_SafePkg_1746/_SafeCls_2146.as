package _SafePkg_1746
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2146 implements IMessageComposer, _SafeCls_47
   {
      
      public static const _SafeStr_10318:int = 1;
      
      public static const _SafeStr_10420:int = 2;
      
      public static const _SafeStr_10875:int = 3;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2146(param1:int, param2:int, param3:String = null)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2);
         if(param3 != null && param3.length > 0)
         {
            _SafeStr_4642.push(param3);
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
 * @identifier _SafeCls_2146 = "_-fv"
 * @identifier _SafePkg_1746 = "_-DX"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_10318 = "_-h16"
 * @identifier _SafeStr_10420 = "_-62J"
 * @identifier _SafeStr_10875 = "_-je"
 */
