package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3862 implements IMessageParser
   {
      
      private var _SafeStr_6600:Dictionary;
      
      public function _SafeCls_3862()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6600 = new Dictionary();
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readInteger();
            _loc2_ = param1.readInteger();
            _SafeStr_6600[_loc5_] = _loc2_;
            _loc4_++;
         }
         return true;
      }
      
      public function get points() : Dictionary
      {
         return _SafeStr_6600;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3862 = "_-o13"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_6600 = "_-02k"
 */
