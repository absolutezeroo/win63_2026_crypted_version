package _SafePkg_2184
{
   import _SafePkg_2102._SafeCls_3574;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3562 implements IMessageParser
   {
      
      private var _items:Array = [];
      
      public function _SafeCls_3562()
      {
         super();
      }
      
      public function get itemCount() : int
      {
         return _items.length;
      }
      
      public function getItemData(param1:int) : _SafeCls_3574
      {
         if(param1 < 0 || param1 >= itemCount)
         {
            return null;
         }
         return _items[param1];
      }
      
      public function flush() : Boolean
      {
         _items = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:String = null;
         if(param1 == null)
         {
            return false;
         }
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readInteger();
            _loc2_ = param1.readString();
            _items.push(new _SafeCls_3574(_loc5_,_loc2_));
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3562 = "_-l9"
 * @identifier _SafeCls_3574 = "_-I17"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 */
