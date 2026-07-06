package _SafePkg_2020
{
   import com.sulake.core.communication.messages.IMessageComposer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2515 implements IMessageComposer
   {
      
      private var _SafeStr_9517:String;
      
      public function _SafeCls_2515(param1:String)
      {
         super();
         _SafeStr_9517 = param1;
      }
      
      public function dispose() : void
      {
      }
      
      public function getMessageArray() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_9517);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2515 = "_-ML"
 * @identifier _SafePkg_2020 = "_-G5"
 * @identifier _SafeStr_9517 = "_-A6"
 */
