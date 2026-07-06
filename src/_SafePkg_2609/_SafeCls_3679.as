package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3679 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_9742:String;
      
      public function _SafeCls_3679(param1:int, param2:String)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_9742 = param2;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_9742];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3679 = "_-l1m"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_9742 = "_-F22"
 */
