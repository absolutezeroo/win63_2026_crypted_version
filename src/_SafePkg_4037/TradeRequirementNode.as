package _SafePkg_4037
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.util.Byte;
   
   public class TradeRequirementNode
   {
      
      public static var TYPE_COIN:int = 0;
      
      public static var TYPE_FURNI:int = 1;
      
      private var _SafeStr_4778:int;
      
      private var _amount:int;
      
      private var _SafeStr_5296:ChestItemType = null;
      
      public function TradeRequirementNode(param1:int, param2:int, param3:ChestItemType = null)
      {
         super();
         _SafeStr_4778 = param1;
         _amount = param2;
         if(_SafeStr_4778 == TYPE_FURNI)
         {
            _SafeStr_5296 = param3;
         }
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : TradeRequirementNode
      {
         var _loc4_:int = param1.readByte();
         var _loc2_:int = param1.readInteger();
         var _loc3_:ChestItemType = null;
         if(_loc4_ == TYPE_FURNI)
         {
            _loc3_ = ChestItemType.readFromMessage(param1);
         }
         return new TradeRequirementNode(_loc4_,_loc2_,_loc3_);
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get itemType() : ChestItemType
      {
         return _SafeStr_5296;
      }
      
      public function addToComposer(param1:Array) : void
      {
         param1.push(new Byte(_SafeStr_4778));
         param1.push(_amount);
         if(_SafeStr_4778 == TYPE_FURNI)
         {
            _SafeStr_5296.addToComposer(param1);
         }
      }
      
      public function deepCopy() : TradeRequirementNode
      {
         return new TradeRequirementNode(_SafeStr_4778,_amount,_SafeStr_5296);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafePkg_4037 = "_-o1t"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5296 = "_-W19"
 */
