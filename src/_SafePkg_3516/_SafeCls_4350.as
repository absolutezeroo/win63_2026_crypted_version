package _SafePkg_3516
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4350 implements IMessageParser
   {
      
      private var _SafeStr_6614:Vector.<_SafeCls_3515> = new Vector.<_SafeCls_3515>(0);
      
      private var _SafeStr_6578:Vector.<String> = new Vector.<String>(0);
      
      public function _SafeCls_4350()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6614 = new Vector.<_SafeCls_3515>(0);
         _SafeStr_6578 = new Vector.<String>(0);
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6614.push(new _SafeCls_3515(param1));
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6578.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
      
      public function get recipeProductItems() : Vector.<_SafeCls_3515>
      {
         return _SafeStr_6614;
      }
      
      public function get usableInventoryFurniClasses() : Vector.<String>
      {
         return _SafeStr_6578;
      }
      
      public function hasData() : Boolean
      {
         return _SafeStr_6614.length > 0 || _SafeStr_6578.length > 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3515 = "_-L2f"
 * @identifier _SafeCls_4350 = "_-G1X"
 * @identifier _SafePkg_3516 = "_-019"
 * @identifier _SafeStr_6578 = "_-Sy"
 * @identifier _SafeStr_6614 = "_-Um"
 */
