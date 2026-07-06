package _SafePkg_2439
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3696 implements IMessageComposer, _SafeCls_47
   {
      
      private var _SafeStr_4642:Array = [0];
      
      public function _SafeCls_3696()
      {
         super();
      }
      
      public function add(param1:int, param2:int, param3:Boolean) : void
      {
         _SafeStr_4642.push(param1,param2,param3);
         var _loc4_:Array = _SafeStr_4642;
         var _loc6_:Number = Number(_loc4_[0]) + 1;
         _loc4_[0] = _loc6_;
      }
      
      public function getMessageArray() : Array
      {
         return this._SafeStr_4642;
      }
      
      public function get size() : int
      {
         return _SafeStr_4642[0];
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
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3696 = "_-H2X"
 * @identifier _SafePkg_2439 = "_-82k"
 * @identifier _SafeStr_4642 = "_-r1r"
 */
