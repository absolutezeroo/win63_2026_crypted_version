package _SafePkg_1727
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1893 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_6709:Array = [];
      
      public function _SafeCls_1893()
      {
         super();
      }
      
      public function getMessageArray() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         _loc1_.push(this._SafeStr_6709.length);
         _loc2_ = 0;
         while(_loc2_ < this._SafeStr_6709.length)
         {
            _loc1_.push(this._SafeStr_6709[_loc2_]);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function addRemovedFriend(param1:int) : void
      {
         this._SafeStr_6709.push(param1);
      }
      
      public function dispose() : void
      {
         this._SafeStr_6709 = null;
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
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1893 = "_-L"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafeStr_6709 = "_-N2R"
 */
