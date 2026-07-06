package _SafePkg_2704
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3020 implements IMessageParser
   {
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_4717:String;
      
      private var _SafeStr_7202:_SafeCls_481;
      
      public function _SafeCls_3020()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get value() : String
      {
         return _SafeStr_4717;
      }
      
      public function get answerCounts() : _SafeCls_481
      {
         return _SafeStr_7202;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = -1;
         _SafeStr_4717 = "";
         _SafeStr_7202 = null;
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc2_:int = 0;
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_4717 = param1.readString();
         _SafeStr_7202 = new _SafeCls_481();
         var _loc5_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc4_ = param1.readString();
            _loc2_ = param1.readInteger();
            _SafeStr_7202.add(_loc4_,_loc2_);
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
 * @identifier _SafeCls_3020 = "_-hB"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7202 = "_-G1s"
 */
