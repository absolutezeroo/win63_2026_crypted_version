package _SafePkg_1746
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2606 implements IMessageComposer, _SafeCls_47
   {
      
      public static const _SafeStr_10605:int = 1;
      
      public static const _SafeStr_11139:int = 2;
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2606(param1:int, param2:int, param3:Vector.<int>)
      {
         super();
         this._SafeStr_4642.push(param1);
         this._SafeStr_4642.push(param2);
         if(param3 == null)
         {
            this._SafeStr_4642.push(0);
            return;
         }
         this._SafeStr_4642.push(param3.length);
         for each(var _loc4_ in param3)
         {
            this._SafeStr_4642.push(_loc4_);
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
 * @identifier _SafeCls_2606 = "_-K"
 * @identifier _SafePkg_1746 = "_-DX"
 * @identifier _SafeStr_4642 = "_-r1r"
 * @identifier _SafeStr_10605 = "_-4C"
 * @identifier _SafeStr_11139 = "_-g1H"
 */
