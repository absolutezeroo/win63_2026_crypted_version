package _SafePkg_3095
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.core.utils._SafeCls_481;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3735 implements IMessageParser
   {
      
      private var _items:_SafeCls_481;
      
      public function _SafeCls_3735()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         if(_items)
         {
            _items.dispose();
            _items = null;
         }
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_3143 = null;
         _items = new _SafeCls_481();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new _SafeCls_3143(param1);
            _items.add(_loc2_.id,_loc2_);
            _loc4_++;
         }
         return true;
      }
      
      public function get items() : _SafeCls_481
      {
         return _items;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3143 = "_-f1L"
 * @identifier _SafeCls_3735 = "_-51z"
 * @identifier _SafePkg_3095 = "_-a21"
 */
