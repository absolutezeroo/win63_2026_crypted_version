package _SafePkg_2623
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4299
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_7459:String;
      
      private var _SafeStr_6705:String;
      
      private var _SafeStr_6082:int;
      
      private var _SafeStr_7937:Boolean;
      
      private var _SafeStr_8597:Vector.<_SafeCls_4391>;
      
      public function _SafeCls_4299(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_4872 = param1.readString();
         _SafeStr_7459 = param1.readString();
         _SafeStr_6705 = param1.readString();
         _SafeStr_6082 = param1.readInteger();
         _SafeStr_7937 = param1.readBoolean();
         _SafeStr_8597 = new Vector.<_SafeCls_4391>();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8597.push(new _SafeCls_4391(param1));
            _loc3_++;
         }
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get actionType() : String
      {
         return _SafeStr_7459;
      }
      
      public function get parameter() : String
      {
         return _SafeStr_6705;
      }
      
      public function get progressCount() : int
      {
         return _SafeStr_6082;
      }
      
      public function get premium() : Boolean
      {
         return _SafeStr_7937;
      }
      
      public function get taskRewards() : Vector.<_SafeCls_4391>
      {
         return _SafeStr_8597;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4299 = "_-x0"
 * @identifier _SafeCls_4391 = "_-m1O"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6082 = "_-Ip"
 * @identifier _SafeStr_6705 = "_-yx"
 * @identifier _SafeStr_7459 = "_-Z20"
 * @identifier _SafeStr_7937 = "_-a2T"
 * @identifier _SafeStr_8597 = "_-WO"
 */
