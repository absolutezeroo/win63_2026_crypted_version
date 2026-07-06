package _SafePkg_1858
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class _SafeCls_3985 implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function _SafeCls_3985()
      {
         super();
      }
      
      public function GetUserNftWardrobeMessageComposer() : *
      {
      }
      
      public function getMessageArray() : Array
      {
         return _SafeStr_4642;
      }
      
      public function dispose() : void
      {
         this._SafeStr_4642 = null;
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3985 = "_-P1U"
 * @identifier _SafePkg_1858 = "_-12N"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
