package _SafePkg_4141
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4269 implements IMessageParser
   {
      
      private var _SafeStr_7554:Vector.<int>;
      
      private var _boundFurnitureNames:Vector.<String>;
      
      public function _SafeCls_4269()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7554 = new Vector.<int>(0);
         _boundFurnitureNames = new Vector.<String>(0);
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7554.push(param1.readInteger());
            _loc3_++;
         }
         _loc2_ = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _boundFurnitureNames.push(param1.readString());
            _loc3_++;
         }
         return true;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return _SafeStr_7554;
      }
      
      public function get boundFurnitureNames() : Vector.<String>
      {
         return _boundFurnitureNames;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4269 = "_-Q1Z"
 * @identifier _SafePkg_4141 = "_-h1S"
 * @identifier _SafeStr_7554 = "_-Y16"
 */
