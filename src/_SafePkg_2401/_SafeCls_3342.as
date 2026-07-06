package _SafePkg_2401
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3342 implements IMessageParser
   {
      
      private var _SafeStr_6226:int;
      
      private var _SafeStr_8700:Array;
      
      public function _SafeCls_3342()
      {
         super();
      }
      
      public function get skillList() : Array
      {
         return _SafeStr_8700;
      }
      
      public function get botId() : int
      {
         return _SafeStr_6226;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6226 = -1;
         _SafeStr_8700 = new Array(0);
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6226 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8700.push(new _SafeCls_4258(param1));
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3342 = "_-OH"
 * @identifier _SafeCls_4258 = "_-22x"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafeStr_6226 = "_-E1N"
 * @identifier _SafeStr_8700 = "_-X2i"
 */
