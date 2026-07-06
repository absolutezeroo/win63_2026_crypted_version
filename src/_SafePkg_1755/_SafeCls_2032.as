package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_2943;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2032 implements IMessageParser
   {
      
      private var _SafeStr_10203:int;
      
      private var _SafeStr_10292:int;
      
      private var _SafeStr_10198:int;
      
      private var _categories:Array;
      
      public function _SafeCls_2032()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         this._categories = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         this._SafeStr_10203 = param1.readInteger();
         this._SafeStr_10292 = param1.readInteger();
         this._SafeStr_10198 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            this._categories.push(new _SafeCls_2943(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get userFriendLimit() : int
      {
         return this._SafeStr_10203;
      }
      
      public function get normalFriendLimit() : int
      {
         return this._SafeStr_10292;
      }
      
      public function get extendedFriendLimit() : int
      {
         return this._SafeStr_10198;
      }
      
      public function get categories() : Array
      {
         return this._categories;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2032 = "_-02T"
 * @identifier _SafeCls_2943 = "_-al"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_10198 = "_-Ul"
 * @identifier _SafeStr_10203 = "_-n10"
 * @identifier _SafeStr_10292 = "_-SA"
 */
