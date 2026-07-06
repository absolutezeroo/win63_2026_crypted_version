package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1852 implements _SafeCls_47
   {
      
      private var _SafeStr_9249:Boolean;
      
      private var _name:String;
      
      private var _desc:String;
      
      private var _SafeStr_5149:Array;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_1852(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _SafeStr_5149 = [];
         super();
         _SafeStr_9249 = param1.readBoolean();
         if(!exists)
         {
            return;
         }
         _name = param1.readString();
         _desc = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_5149.push(param1.readString());
            _loc3_++;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_5149 = null;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get desc() : String
      {
         return _desc;
      }
      
      public function get tags() : Array
      {
         return _SafeStr_5149;
      }
      
      public function get exists() : Boolean
      {
         return _SafeStr_9249;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1852 = "_-k1n"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_5149 = "_-9C"
 * @identifier _SafeStr_9249 = "_-ly"
 */
