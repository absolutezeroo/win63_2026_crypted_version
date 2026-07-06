package _SafePkg_2376
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2375 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_2375(param1:int, param2:Vector.<int>)
      {
         var _loc3_:int = 0;
         _SafeStr_4642 = [];
         super();
         _SafeStr_4642.push(param1);
         _SafeStr_4642.push(param2.length);
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            _SafeStr_4642.push(param2[_loc3_]);
            _loc3_++;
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
 * @identifier _SafeCls_2375 = "_-M2a"
 * @identifier _SafePkg_2376 = "_-S1I"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
