package _SafePkg_2937
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2936 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2936(param1:Vector.<_SafeCls_3003>)
      {
         super();
         _SafeStr_4642.push(param1.length * 3);
         for each(var _loc2_ in param1)
         {
            _SafeStr_4642.push(_loc2_.dayIndex);
            _SafeStr_4642.push(_loc2_.stepIndex);
            _SafeStr_4642.push(_loc2_.giftIndex);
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
 * @identifier _SafeCls_2936 = "_-Ea"
 * @identifier _SafeCls_3003 = "_-I1b"
 * @identifier _SafePkg_2937 = "_-016"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
