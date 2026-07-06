package _SafePkg_2514
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3854 implements IMessageParser
   {
      
      private var _SafeStr_7507:Vector.<int>;
      
      public function _SafeCls_3854()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7507 = new Vector.<int>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7507.push(param1.readInteger());
            _loc3_ += 1;
         }
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7507 = null;
         return true;
      }
      
      public function get stripIds() : Vector.<int>
      {
         return _SafeStr_7507;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3854 = "_-Co"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_7507 = "_-J20"
 */
