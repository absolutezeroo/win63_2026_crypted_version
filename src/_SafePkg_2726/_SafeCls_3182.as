package _SafePkg_2726
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3182 implements IMessageParser
   {
      
      private var _items:Vector.<_SafeCls_3102>;
      
      public function _SafeCls_3182()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _items = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _items = new Vector.<_SafeCls_3102>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _items.push(new _SafeCls_3102(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get items() : Vector.<_SafeCls_3102>
      {
         return _items;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafeCls_3182 = "_-21J"
 * @identifier _SafePkg_2726 = "_-mG"
 */
