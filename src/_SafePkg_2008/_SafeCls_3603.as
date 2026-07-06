package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3603 implements _SafeCls_47, _SafeCls_2502
   {
      
      private var _SafeStr_7782:_SafeCls_481;
      
      private var _SafeStr_7668:_SafeCls_481;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_3603(param1:IMessageDataWrapper)
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         _SafeStr_7782 = new _SafeCls_481();
         _SafeStr_7668 = new _SafeCls_481();
         super();
         var _loc4_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1.readInteger();
            _loc3_ = param1.readInteger();
            _loc2_ = param1.readInteger();
            _SafeStr_7782.add(_loc6_,_loc3_);
            _SafeStr_7668.add(_loc6_,_loc2_);
            _loc5_++;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         this._SafeStr_7782 = null;
         this._SafeStr_7668 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get categoryToCurrentUserCountMap() : _SafeCls_481
      {
         return _SafeStr_7782;
      }
      
      public function get categoryToMaxUserCountMap() : _SafeCls_481
      {
         return _SafeStr_7668;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2502 = "_-52T"
 * @identifier _SafeCls_3603 = "_-32j"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_7668 = "_-QI"
 * @identifier _SafeStr_7782 = "_-5O"
 */
