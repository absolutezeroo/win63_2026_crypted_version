package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2503 implements _SafeCls_47, _SafeCls_2502
   {
      
      private var _entries:Array;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_2503(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _entries = [];
         super();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _entries.push(new _SafeCls_4304(param1));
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
         if(_entries != null)
         {
            for each(var _loc1_ in _entries)
            {
               _loc1_.dispose();
            }
         }
         _entries = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get entries() : Array
      {
         return _entries;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2502 = "_-52T"
 * @identifier _SafeCls_2503 = "_-b1k"
 * @identifier _SafeCls_4304 = "_-x13"
 * @identifier _SafePkg_2008 = "_-G2K"
 */
