package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4488 implements _SafeCls_47
   {
      
      private var _goalCode:String;
      
      private var _SafeStr_6544:Array;
      
      public function _SafeCls_4488(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _SafeStr_6544 = [];
         super();
         _goalCode = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6544.push(new _SafeCls_4504(param1));
            _loc3_++;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_6544 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_6544 == null;
      }
      
      public function get hof() : Array
      {
         return _SafeStr_6544;
      }
      
      public function get goalCode() : String
      {
         return _goalCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_4488 = "_-TQ"
 * @identifier _SafeCls_4504 = "_-52U"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_6544 = "_-V2i"
 */
