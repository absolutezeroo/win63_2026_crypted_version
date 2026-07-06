package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3958 implements _SafeCls_47, _SafeCls_2502
   {
      
      private var _SafeStr_5149:Array;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_3958(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _SafeStr_5149 = [];
         super();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5149.push(new _SafeCls_4093(param1));
            _loc3_++;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         this._SafeStr_5149 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get tags() : Array
      {
         return _SafeStr_5149;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2502 = "_-52T"
 * @identifier _SafeCls_3958 = "_-j1P"
 * @identifier _SafeCls_4093 = "_-Lr"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5149 = "_-9C"
 */
