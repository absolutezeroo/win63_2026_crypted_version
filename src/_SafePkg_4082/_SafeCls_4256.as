package _SafePkg_4082
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4256 implements IMessageParser
   {
      
      private var _SafeStr_6374:Array;
      
      private var _SafeStr_5260:Array;
      
      private var _SafeStr_8989:_SafeCls_4475;
      
      public function _SafeCls_4256()
      {
         super();
         _SafeStr_8989 = new _SafeCls_4475();
         _SafeStr_6374 = [];
         _SafeStr_5260 = [];
      }
      
      public function get habbicons() : Array
      {
         return _SafeStr_6374;
      }
      
      public function get recentHabbiconIds() : Array
      {
         return _SafeStr_5260;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6374 = [];
         _SafeStr_5260 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_6374 = [];
         _SafeStr_5260 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6374.push(_SafeStr_8989.parse(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5260.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4256 = "_-v1I"
 * @identifier _SafeCls_4475 = "_-KL"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_5260 = "_-84"
 * @identifier _SafeStr_6374 = "_-H2W"
 * @identifier _SafeStr_8989 = "_-S1h"
 */
