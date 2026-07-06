package _SafePkg_2424
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3064 implements IMessageComposer
   {
      
      private var _SafeStr_9376:int;
      
      private var _SafeStr_10140:int;
      
      public function _SafeCls_3064(param1:int, param2:int)
      {
         super();
         _SafeStr_9376 = param1;
         _SafeStr_10140 = param2;
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_9376,_SafeStr_10140];
      }
      
      public function dispose() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3064 = "_-j1h"
 * @identifier _SafePkg_2424 = "_-JN"
 * @identifier _SafeStr_9376 = "_-Y2J"
 * @identifier _SafeStr_10140 = "_-X1e"
 */
