package _SafePkg_1755
{
   import _SafePkg_1764._SafeCls_1774;
   import _SafePkg_1764._SafeCls_2943;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2817 implements IMessageParser
   {
      
      private var _SafeStr_10092:Array;
      
      private var _SafeStr_9251:Array;
      
      private var _SafeStr_9790:Array;
      
      private var _SafeStr_9019:Array;
      
      public function _SafeCls_2817()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         this._SafeStr_10092 = [];
         this._SafeStr_9251 = [];
         this._SafeStr_9790 = [];
         this._SafeStr_9019 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            this._SafeStr_10092.push(new _SafeCls_2943(param1));
            _loc5_++;
         }
         var _loc3_:int = param1.readInteger();
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = param1.readInteger();
            if(_loc6_ == -1)
            {
               _loc4_ = param1.readInteger();
               this._SafeStr_9251.push(_loc4_);
            }
            else if(_loc6_ == 0)
            {
               this._SafeStr_9019.push(new _SafeCls_1774(param1));
            }
            else if(_loc6_ == 1)
            {
               this._SafeStr_9790.push(new _SafeCls_1774(param1));
            }
            _loc5_++;
         }
         return true;
      }
      
      public function get cats() : Array
      {
         return this._SafeStr_10092;
      }
      
      public function get removedFriendIds() : Array
      {
         return this._SafeStr_9251;
      }
      
      public function get addedFriends() : Array
      {
         return this._SafeStr_9790;
      }
      
      public function get updatedFriends() : Array
      {
         return this._SafeStr_9019;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1774 = "_-Jd"
 * @identifier _SafeCls_2817 = "_-O1b"
 * @identifier _SafeCls_2943 = "_-al"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_9019 = "_-y1w"
 * @identifier _SafeStr_9251 = "_-N1t"
 * @identifier _SafeStr_9790 = "_-U1T"
 * @identifier _SafeStr_10092 = "_-V2O"
 */
