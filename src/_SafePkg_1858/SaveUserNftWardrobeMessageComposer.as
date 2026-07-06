package _SafePkg_1858
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   public class SaveUserNftWardrobeMessageComposer implements IMessageComposer
   {
      
      private var _SafeStr_4642:Array = [];
      
      public function SaveUserNftWardrobeMessageComposer(param1:String)
      {
         super();
         _SafeStr_4642.push(param1);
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
 * @identifier _SafePkg_1858 = "_-12N"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
