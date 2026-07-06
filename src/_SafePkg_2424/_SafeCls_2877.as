package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2877 implements IMessageComposer
   {
      
      private var _SafeStr_9368:int;
      
      public function _SafeCls_2877(param1:int)
      {
         super();
         _SafeStr_9368 = param1;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9368];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2877 = "_-21D"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafeStr_9368 = "_-W2B"
 */
