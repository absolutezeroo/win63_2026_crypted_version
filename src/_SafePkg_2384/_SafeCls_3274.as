package _SafePkg_2384
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3274 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3274(param1:Array, param2:Boolean, param3:int, param4:String)
      {
         var _loc5_:int = 0;
         _SafeStr_4642 = [];
         super();
         this._SafeStr_4642.push(param1.length);
         _loc5_ = 0;
         while(_loc5_ < param1.length)
         {
            this._SafeStr_4642.push(param1[_loc5_]);
            _loc5_++;
         }
         this._SafeStr_4642.push(param2);
         this._SafeStr_4642.push(param3);
         this._SafeStr_4642.push(param4);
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
 * @identifier _SafeCls_3274 = "_-527"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
