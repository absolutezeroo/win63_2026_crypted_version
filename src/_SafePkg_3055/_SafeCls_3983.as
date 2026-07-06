package _SafePkg_3055
{
   import _SafePkg_2411._SafeCls_2410;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3983 implements IMessageParser
   {
      
      private var _stuffId:int;
      
      private var _SafeStr_6150:Vector.<_SafeCls_2410>;
      
      private var _endTime:int;
      
      public function _SafeCls_3983()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _stuffId = -1;
         for each(var _loc1_ in _SafeStr_6150)
         {
            _loc1_.dispose();
         }
         _SafeStr_6150 = new Vector.<_SafeCls_2410>(0);
         _endTime = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         _stuffId = param1.readInteger();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_6150.push(new _SafeCls_2410(param1));
            _loc2_++;
         }
         _endTime = param1.readInteger();
         return true;
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get achievements() : Vector.<_SafeCls_2410>
      {
         return _SafeStr_6150;
      }
      
      public function get endTime() : int
      {
         return _endTime;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2410 = "_-qM"
 * @identifier _SafeCls_3983 = "_-8L"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_3055 = "_-G1W"
 * @identifier _SafeStr_6150 = "_-C1c"
 */
