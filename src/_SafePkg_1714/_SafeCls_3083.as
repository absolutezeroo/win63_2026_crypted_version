package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3083 implements IMessageParser
   {
      
      private var _SafeStr_9884:Boolean;
      
      private var _SafeStr_9220:int;
      
      private var _stuffTypes:Array;
      
      private var _boxTypes:Array;
      
      private var _ribbonTypes:Array;
      
      private var _defaultStuffTypes:Array;
      
      public function _SafeCls_3083()
      {
         super();
      }
      
      public function get isWrappingEnabled() : Boolean
      {
         return _SafeStr_9884;
      }
      
      public function get wrappingPrice() : int
      {
         return _SafeStr_9220;
      }
      
      public function get stuffTypes() : Array
      {
         return _stuffTypes;
      }
      
      public function get boxTypes() : Array
      {
         return _boxTypes;
      }
      
      public function get ribbonTypes() : Array
      {
         return _ribbonTypes;
      }
      
      public function get defaultStuffTypes() : Array
      {
         return _defaultStuffTypes;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _stuffTypes = [];
         _boxTypes = [];
         _ribbonTypes = [];
         _defaultStuffTypes = [];
         _SafeStr_9884 = param1.readBoolean();
         _SafeStr_9220 = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _stuffTypes.push(param1.readInteger());
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _boxTypes.push(param1.readInteger());
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _ribbonTypes.push(param1.readInteger());
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _defaultStuffTypes.push(param1.readInteger());
            _loc3_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3083 = "_-eq"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_9220 = "_-xg"
 * @identifier _SafeStr_9884 = "_-X2g"
 */
