package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3349 implements IMessageParser
   {
      
      private var _offerIds:Vector.<int>;
      
      private var _SafeStr_7256:Boolean;
      
      public function _SafeCls_3349()
      {
         super();
      }
      
      public function get offerIds() : Vector.<int>
      {
         return _offerIds;
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
      
      public function flush() : Boolean
      {
         _offerIds = null;
         _SafeStr_7256 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _offerIds = new Vector.<int>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _offerIds.push(param1.readInteger());
            _loc3_++;
         }
         _SafeStr_7256 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3349 = "_-N2H"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_7256 = "_-xp"
 */
