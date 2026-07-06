package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3000 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array = [];
      
      public function _SafeCls_3000(param1:int, param2:_SafeCls_481)
      {
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2.length * 2);
         for each(var _loc3_ in param2.getKeys())
         {
            _SafeStr_4556.push(_loc3_);
            _SafeStr_4556.push(param2.getValue(_loc3_));
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3000 = "_-iG"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
