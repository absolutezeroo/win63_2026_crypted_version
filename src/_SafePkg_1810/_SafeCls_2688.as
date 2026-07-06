package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2688 implements IMessageParser
   {
      
      private var _SafeStr_4778:String;
      
      private var _parameters:_SafeCls_481;
      
      public function _SafeCls_2688()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4778 = null;
         _parameters = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:String = null;
         var _loc4_:String = null;
         _SafeStr_4778 = param1.readString();
         _parameters = new _SafeCls_481();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = param1.readString();
            _loc4_ = param1.readString();
            _parameters.add(_loc5_,_loc4_);
            _loc3_++;
         }
         return true;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get parameters() : _SafeCls_481
      {
         return _parameters;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2688 = "_-Ey"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_4778 = "_-Z2q"
 */
