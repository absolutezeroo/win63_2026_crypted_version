package _SafePkg_1744
{
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3109
   {
      
      private var _name:String;
      
      private var _SafeStr_4743:int;
      
      private var _queues:_SafeCls_481;
      
      public function _SafeCls_3109(param1:String, param2:int)
      {
         super();
         _name = param1;
         _SafeStr_4743 = param2;
         _queues = new _SafeCls_481();
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get target() : int
      {
         return _SafeStr_4743;
      }
      
      public function get queueTypes() : Array
      {
         return _queues.getKeys();
      }
      
      public function getQueueSize(param1:String) : int
      {
         return _queues.getValue(param1);
      }
      
      public function addQueue(param1:String, param2:int) : void
      {
         _queues.add(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3109 = "_-QZ"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_4743 = "_-v1S"
 */
