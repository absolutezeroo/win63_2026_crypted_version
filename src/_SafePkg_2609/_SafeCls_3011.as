package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3011 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array;
      
      public function _SafeCls_3011(param1:int, param2:String)
      {
         super();
         _SafeStr_4642 = [param1,param2];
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
 * @identifier _SafeCls_3011 = "_-Gh"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
