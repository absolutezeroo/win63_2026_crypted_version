package _SafePkg_1714
{
   import _SafePkg_1731._SafeCls_3030;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4049 implements IMessageParser
   {
      
      private var _SafeStr_8483:Boolean;
      
      private var _rooms:Array;
      
      public function _SafeCls_4049()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return false;
      }
      
      public function get rooms() : Array
      {
         return _rooms;
      }
      
      public function get isVip() : Boolean
      {
         return _SafeStr_8483;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:String = null;
         var _loc4_:Boolean = false;
         var _loc7_:_SafeCls_3030 = null;
         _rooms = [];
         _SafeStr_8483 = param1.readBoolean();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = param1.readInteger();
            _loc6_ = param1.readString();
            _loc4_ = param1.readBoolean();
            _loc7_ = new _SafeCls_3030(_loc5_,_loc6_,_loc4_);
            _rooms.push(_loc7_);
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3030 = "_-f1b"
 * @identifier _SafeCls_4049 = "_-L1U"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_8483 = "_-H2n"
 */
