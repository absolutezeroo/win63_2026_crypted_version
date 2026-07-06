package _SafePkg_2452
{
   import _SafePkg_1710._SafeCls_3247;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3887 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_8417:Array;
      
      public function _SafeCls_3887()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8417 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6722 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8417.push(new _SafeCls_3247(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get bannedUsers() : Array
      {
         return _SafeStr_8417;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3247 = "_-K2n"
 * @identifier _SafeCls_3887 = "_-gB"
 * @identifier _SafePkg_1710 = "_-M27"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_8417 = "_-j1F"
 */
