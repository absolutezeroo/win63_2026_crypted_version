package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4395
   {
      
      public static const _SafeStr_10717:int = 0;
      
      public static const _SafeStr_11006:int = 1;
      
      public static const _SafeStr_11202:int = 2;
      
      public static const _SafeStr_10859:int = 3;
      
      public static const _SafeStr_10584:int = 4;
      
      public static const TYPE_SELFIE:int = 5;
      
      public static const _SafeStr_11163:int = 6;
      
      private var _SafeStr_9373:int;
      
      private var _context:Dictionary;
      
      private var _SafeStr_8780:Array;
      
      public function _SafeCls_4395(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         _context = new Dictionary();
         _SafeStr_8780 = [];
         super();
         _SafeStr_9373 = param1.readByte();
         var _loc2_:int = param1.readShort();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readString();
            switch(_loc6_ = param1.readByte())
            {
               case 0:
                  _context[_loc3_] = param1.readBoolean();
                  break;
               case 1:
                  _context[_loc3_] = param1.readInteger();
                  break;
               case 2:
                  _context[_loc3_] = param1.readString();
                  break;
               default:
                  throw new Error("Unknown data type " + _loc6_);
            }
            _loc4_++;
         }
         var _loc7_:int = param1.readShort();
         _loc5_ = 0;
         while(_loc5_ < _loc7_)
         {
            _SafeStr_8780.push(new _SafeCls_4385(param1));
            _loc5_++;
         }
      }
      
      public function get recordType() : int
      {
         return _SafeStr_9373;
      }
      
      public function get context() : Dictionary
      {
         return _context;
      }
      
      public function get chatlog() : Array
      {
         return _SafeStr_8780;
      }
      
      public function get roomId() : int
      {
         return getInt("roomId");
      }
      
      public function get roomName() : String
      {
         return _context["roomName"] as String;
      }
      
      public function get groupId() : int
      {
         return getInt("groupId");
      }
      
      public function get threadId() : int
      {
         return getInt("threadId");
      }
      
      public function get messageId() : int
      {
         return getInt("messageId");
      }
      
      private function getInt(param1:String) : int
      {
         var _loc2_:* = _context[param1];
         if(_loc2_ == null)
         {
            return 0;
         }
         return _loc2_ as int;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4385 = "_-BZ"
 * @identifier _SafeCls_4395 = "_-H5"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_8780 = "_-oe"
 * @identifier _SafeStr_9373 = "_-P16"
 * @identifier _SafeStr_10584 = "_-S2X"
 * @identifier _SafeStr_10717 = "_-c1i"
 * @identifier _SafeStr_10859 = "_-k1g"
 * @identifier _SafeStr_11006 = "_-y1s"
 * @identifier _SafeStr_11163 = "_-G1i"
 * @identifier _SafeStr_11202 = "_-R1p"
 */
