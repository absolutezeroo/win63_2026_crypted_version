package _SafePkg_2576
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SharedGlobalPlaceholderList
   {
      
      private var _SafeStr_8402:Vector.<SharedGlobalPlaceholder>;
      
      public function SharedGlobalPlaceholderList(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_8402 = new Vector.<SharedGlobalPlaceholder>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8402.push(new SharedGlobalPlaceholder(param1));
            _loc3_++;
         }
      }
      
      public function get sharedPlaceholders() : Vector.<SharedGlobalPlaceholder>
      {
         return _SafeStr_8402;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafeStr_8402 = "_-W1r"
 */
