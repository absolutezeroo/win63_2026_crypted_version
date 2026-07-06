package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_3334;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2237 implements IMessageParser
   {
      
      private var _SafeStr_5023:Array;
      
      private var _others:Array;
      
      public function _SafeCls_2237()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         this._SafeStr_5023 = [];
         this._others = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._SafeStr_5023.push(new _SafeCls_3334(param1));
            _loc3_++;
         }
         var _loc4_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc4_)
         {
            this._others.push(new _SafeCls_3334(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get friends() : Array
      {
         return this._SafeStr_5023;
      }
      
      public function get others() : Array
      {
         return this._others;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2237 = "_-829"
 * @identifier _SafeCls_3334 = "_-z14"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_5023 = "_-72B"
 */
