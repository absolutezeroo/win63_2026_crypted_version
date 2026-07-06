package _SafePkg_2557
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3872 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3872(param1:Array)
      {
         var _loc2_:int = 0;
         _SafeStr_4642 = [];
         super();
         this._SafeStr_4642.push(param1.length);
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            this._SafeStr_4642.push(param1[_loc2_]);
            _loc2_++;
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
 * @identifier _SafeCls_3872 = "_-l1"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
