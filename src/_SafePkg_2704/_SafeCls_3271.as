package _SafePkg_2704
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3271 implements IMessageParser
   {
      
      private var _SafeStr_8269:String = null;
      
      private var _SafeStr_7761:int = -1;
      
      private var _SafeStr_7612:int = -1;
      
      private var _SafeStr_7633:int = -1;
      
      private var _SafeStr_5003:Dictionary = null;
      
      public function _SafeCls_3271()
      {
         super();
      }
      
      public function get pollType() : String
      {
         return _SafeStr_8269;
      }
      
      public function get pollId() : int
      {
         return _SafeStr_7761;
      }
      
      public function get questionId() : int
      {
         return _SafeStr_7612;
      }
      
      public function get duration() : int
      {
         return _SafeStr_7633;
      }
      
      public function get question() : Dictionary
      {
         return _SafeStr_5003;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8269 = null;
         _SafeStr_7761 = -1;
         _SafeStr_7612 = -1;
         _SafeStr_7633 = -1;
         _SafeStr_5003 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _SafeStr_8269 = param1.readString();
         _SafeStr_7761 = param1.readInteger();
         _SafeStr_7612 = param1.readInteger();
         _SafeStr_7633 = param1.readInteger();
         _SafeStr_5003 = new Dictionary();
         _SafeStr_5003["id"] = param1.readInteger();
         _SafeStr_5003["number"] = param1.readInteger();
         _SafeStr_5003["type"] = param1.readInteger();
         _SafeStr_5003["content"] = param1.readString();
         if(_SafeStr_5003["type"] == 1 || _SafeStr_5003["type"] == 2)
         {
            _SafeStr_5003["selection_min"] = param1.readInteger();
            _loc2_ = param1.readInteger();
            var _loc4_:Array = [];
            var _loc5_:Array = [];
            _SafeStr_5003["selections"] = _loc4_;
            _SafeStr_5003["selection_values"] = _loc5_;
            _SafeStr_5003["selection_count"] = _loc2_;
            _SafeStr_5003["selection_max"] = _loc2_;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc5_.push(param1.readString());
               _loc4_.push(param1.readString());
               _loc3_++;
            }
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3271 = "_-Z7"
 * @identifier _SafePkg_2704 = "_-92P"
 * @identifier _SafeStr_5003 = "_-ZU"
 * @identifier _SafeStr_7612 = "_-V23"
 * @identifier _SafeStr_7633 = "_-K19"
 * @identifier _SafeStr_7761 = "_-u1E"
 * @identifier _SafeStr_8269 = "_-S1t"
 */
