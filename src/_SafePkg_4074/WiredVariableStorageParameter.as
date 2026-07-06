package _SafePkg_4074
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class WiredVariableStorageParameter
   {
      
      private var _SafeStr_9014:String;
      
      private var _SafeStr_4717:int;
      
      private var _creationTime:Number;
      
      private var _SafeStr_9514:String;
      
      private var _lastUpdateTime:Number;
      
      private var _SafeStr_10015:String;
      
      public function WiredVariableStorageParameter(param1:IMessageDataWrapper, param2:Boolean = false)
      {
         super();
         if(param2)
         {
            _SafeStr_9014 = param1.readString();
         }
         _SafeStr_4717 = param1.readInteger();
         _creationTime = param1.readLong();
         _SafeStr_9514 = param1.readString();
         _lastUpdateTime = param1.readLong();
         _SafeStr_10015 = param1.readString();
      }
      
      public function get variableId() : String
      {
         return _SafeStr_9014;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function get creationTime() : Number
      {
         return _creationTime;
      }
      
      public function get creationTimeStr() : String
      {
         return _SafeStr_9514;
      }
      
      public function get lastUpdateTime() : Number
      {
         return _lastUpdateTime;
      }
      
      public function get lastUpdateTimeStr() : String
      {
         return _SafeStr_10015;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4074 = "_-v1K"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_9014 = "_-1e"
 * @identifier _SafeStr_9514 = "_-T2p"
 * @identifier _SafeStr_10015 = "_-l7"
 */
