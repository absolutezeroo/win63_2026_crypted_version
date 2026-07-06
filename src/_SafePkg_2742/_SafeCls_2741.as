package _SafePkg_2742
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2741 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_2741(param1:Vector.<int>)
      {
         super();
         _SafeStr_4642.push(param1.length);
         for each(var _loc2_ in param1)
         {
            _SafeStr_4642.push(_loc2_);
         }
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2741 = "_-h1N"
 * @identifier _SafePkg_2742 = "_-iZ"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
