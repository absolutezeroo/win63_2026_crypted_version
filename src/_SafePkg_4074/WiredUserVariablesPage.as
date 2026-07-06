package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredUserVariablesPage
   {
      
      private var _SafeStr_9014:String = null;
      
      private var _totalEntries:int;
      
      private var _SafeStr_4846:int;
      
      private var _amount:int;
      
      private var _SafeStr_5134:Vector.<WiredUserVariablesElement>;
      
      private var _SafeStr_9598:int;
      
      private var _SafeStr_8792:int;
      
      public function WiredUserVariablesPage(param1:IMessageDataWrapper)
      {
         var _loc3_:* = undefined;
         super();
         _SafeStr_9014 = param1.readString();
         _totalEntries = param1.readInteger();
         _SafeStr_4846 = param1.readInteger();
         _amount = param1.readInteger();
         _SafeStr_5134 = new Vector.<WiredUserVariablesElement>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5134.push(new WiredUserVariablesElement(param1));
            _loc3_++;
         }
         _SafeStr_9598 = param1.readInteger();
         _SafeStr_8792 = param1.readInteger();
      }
      
      public function get variableId() : String
      {
         return _SafeStr_9014;
      }
      
      public function get totalEntries() : int
      {
         return _totalEntries;
      }
      
      public function get currentPage() : int
      {
         return _SafeStr_4846;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get elements() : Vector.<WiredUserVariablesElement>
      {
         return _SafeStr_5134;
      }
      
      public function get userTypeFilter() : int
      {
         return _SafeStr_9598;
      }
      
      public function get sortTypFilter() : int
      {
         return _SafeStr_8792;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_5134 = "_-eB"
 * @identifier _SafeStr_8792 = "_-cj"
 * @identifier _SafeStr_9014 = "_-1e"
 * @identifier _SafeStr_9598 = "_-O16"
 */
