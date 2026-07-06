package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4407
   {
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _rooms:Array;
      
      public function _SafeCls_4407(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _rooms = [];
         super();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _rooms.push(new _SafeCls_4395(param1));
            _loc3_++;
         }
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get rooms() : Array
      {
         return _rooms;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4395 = "_-H5"
 * @identifier _SafeCls_4407 = "_-JC"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_5971 = "_-E11"
 */
