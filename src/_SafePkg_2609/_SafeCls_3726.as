package _SafePkg_2609
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3726 implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4575:int = 0;
      
      public function _SafeCls_3726(param1:int, param2:int = 0)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_4575 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_4575];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3726 = "_-q1D"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4575 = "_-R1F"
 * @identifier _SafeStr_4841 = "_-jU"
 */
