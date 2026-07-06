package _SafePkg_3044
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3043 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3043(param1:Boolean, param2:Vector.<int>)
      {
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2.length);
         for each(var _loc3_ in param2)
         {
            _SafeStr_4642.push(_loc3_);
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
 * @identifier _SafeCls_3043 = "_-82I"
 * @identifier _SafePkg_3044 = "_-Z2D"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
