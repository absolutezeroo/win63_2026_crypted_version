package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.Dictionary;
   
   public class WiredUserPermanentVariablesList
   {
      
      private var _SafeStr_8548:int;
      
      private var _SafeStr_9748:int;
      
      private var _SafeStr_8879:String;
      
      private var _SafeStr_9240:String;
      
      private var _SafeStr_5889:int;
      
      private var _ownerName:String;
      
      private var _SafeStr_10001:String;
      
      private var _SafeStr_8469:Vector.<WiredVariableStorageParameter>;
      
      private var _SafeStr_7468:Dictionary;
      
      public function WiredUserPermanentVariablesList(param1:IMessageDataWrapper)
      {
         var _loc3_:* = undefined;
         var _loc4_:WiredVariableStorageParameter = null;
         super();
         _SafeStr_8548 = param1.readInteger();
         _SafeStr_9748 = param1.readInteger();
         _SafeStr_8879 = param1.readString();
         _SafeStr_9240 = param1.readString();
         if(_SafeStr_8548 != 1)
         {
            _SafeStr_5889 = param1.readInteger();
            _ownerName = param1.readString();
            _SafeStr_10001 = param1.readString();
         }
         _SafeStr_8469 = new Vector.<WiredVariableStorageParameter>();
         _SafeStr_7468 = new Dictionary();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new WiredVariableStorageParameter(param1,true);
            _SafeStr_8469.push(_loc4_);
            _SafeStr_7468[_loc4_.variableId] = true;
            _loc3_++;
         }
      }
      
      public function get entityType() : int
      {
         return _SafeStr_8548;
      }
      
      public function get entityId() : int
      {
         return _SafeStr_9748;
      }
      
      public function get entityName() : String
      {
         return _SafeStr_8879;
      }
      
      public function get entityFigure() : String
      {
         return _SafeStr_9240;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get ownerFigure() : String
      {
         return _SafeStr_10001;
      }
      
      public function get variableStorage() : Vector.<WiredVariableStorageParameter>
      {
         return _SafeStr_8469;
      }
      
      public function get variableIds() : Dictionary
      {
         return _SafeStr_7468;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_7468 = "_-hv"
 * @identifier _SafeStr_8469 = "_-u1A"
 * @identifier _SafeStr_8548 = "_-J2Y"
 * @identifier _SafeStr_8879 = "_-L2r"
 * @identifier _SafeStr_9240 = "_-U12"
 * @identifier _SafeStr_9748 = "_-a2P"
 * @identifier _SafeStr_10001 = "_-32Y"
 */
