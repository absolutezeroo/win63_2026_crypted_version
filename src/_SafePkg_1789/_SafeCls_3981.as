package _SafePkg_1789
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3981 implements IMessageComposer
   {
      
      private var _SafeStr_4556:Array;
      
      public function _SafeCls_3981(param1:int, param2:Array)
      {
         var _loc3_:int = 0;
         _SafeStr_4556 = [];
         super();
         _SafeStr_4556.push(param1);
         _SafeStr_4556.push(param2.length);
         _loc3_ = 0;
         while(_loc3_ < param2.length)
         {
            _SafeStr_4556.push(int(param2[_loc3_]));
            _loc3_++;
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4556;
      }
      
      public function dispose() : void
      {
         _SafeStr_4556 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3981 = "_-s1t"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
