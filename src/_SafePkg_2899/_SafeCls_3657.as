package _SafePkg_2899
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3657 implements IMessageParser
   {
      
      private var _SafeStr_5290:_SafeCls_481;
      
      public function _SafeCls_3657()
      {
         super();
         _SafeStr_5290 = new _SafeCls_481();
      }
      
      public function get songDiskCount() : int
      {
         return _SafeStr_5290.length;
      }
      
      public function getDiskId(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_5290.length)
         {
            return _SafeStr_5290.getKey(param1);
         }
         return -1;
      }
      
      public function getSongId(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_5290.length)
         {
            return _SafeStr_5290.getWithIndex(param1);
         }
         return -1;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5290.reset();
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = param1.readInteger();
            _loc5_ = param1.readInteger();
            _SafeStr_5290.add(_loc4_,_loc5_);
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3657 = "_-11m"
 * @identifier _SafePkg_2899 = "_-S1B"
 * @identifier _SafeStr_5290 = "_-B2a"
 */
