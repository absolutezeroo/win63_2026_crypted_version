package _SafePkg_4040
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class _SafeCls_4039 implements IMessageParser
   {
      
      private var _SafeStr_7618:int;
      
      private var _SafeStr_7016:Array = [];
      
      public function _SafeCls_4039()
      {
         super();
      }
      
      public function get gameTypeId() : int
      {
         return _SafeStr_7618;
      }
      
      public function get winners() : Array
      {
         return _SafeStr_7016;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7618 = -1;
         _SafeStr_7016 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7618 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7016.push(new _SafeCls_4491(param1));
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4039 = "_-H2I"
 * @identifier _SafeCls_4491 = "_-zb"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_7016 = "_-w1D"
 * @identifier _SafeStr_7618 = "_-Cv"
 */
