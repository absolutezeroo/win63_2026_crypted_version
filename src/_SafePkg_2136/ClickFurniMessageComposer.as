package _SafePkg_2136
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class ClickFurniMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_4778:int = 0;
      
      public function ClickFurniMessageComposer(param1:int, param2:int = 0)
      {
         super();
         _SafeStr_4841 = param1;
         _SafeStr_4778 = param2;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         return [_SafeStr_4841,_SafeStr_4778];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4841 = "_-jU"
 */
