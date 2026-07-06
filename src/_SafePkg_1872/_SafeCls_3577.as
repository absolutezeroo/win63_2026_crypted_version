package _SafePkg_1872
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3577 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3577(param1:String, param2:Array)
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
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         _SafeStr_4642 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3577 = "_-LH"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
