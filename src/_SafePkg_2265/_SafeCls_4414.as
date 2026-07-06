package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4414 implements IMessageParser
   {
      
      private var _SafeStr_9596:int;
      
      private var _SafeStr_8454:Array;
      
      public function _SafeCls_4414()
      {
         super();
      }
      
      public function get percentage() : int
      {
         return _SafeStr_9596;
      }
      
      public function get finishedPlayers() : Array
      {
         return _SafeStr_8454;
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_9596 = param1.readInteger();
         _SafeStr_8454 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8454.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4414 = "_-V2h"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_8454 = "_-5R"
 * @identifier _SafeStr_9596 = "_-L2n"
 */
