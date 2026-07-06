package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3104 implements _SafeCls_47, _SafeCls_2502
   {
      
      private var _SafeStr_5470:int;
      
      private var _SafeStr_6170:String;
      
      private var _rooms:Array;
      
      private var _SafeStr_6569:_SafeCls_3928;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_3104(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _rooms = [];
         super();
         _SafeStr_5470 = param1.readInteger();
         _SafeStr_6170 = param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _rooms.push(new _SafeCls_2172(param1));
            _loc3_++;
         }
         var _loc4_:Boolean = param1.readBoolean();
         if(_loc4_)
         {
            _SafeStr_6569 = new _SafeCls_3928(param1);
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(this._rooms != null)
         {
            for each(var _loc1_ in this._rooms)
            {
               _loc1_.dispose();
            }
         }
         if(_SafeStr_6569 != null)
         {
            _SafeStr_6569.dispose();
            _SafeStr_6569 = null;
         }
         this._rooms = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get searchType() : int
      {
         return _SafeStr_5470;
      }
      
      public function get searchParam() : String
      {
         return _SafeStr_6170;
      }
      
      public function get rooms() : Array
      {
         return _rooms;
      }
      
      public function get ad() : _SafeCls_3928
      {
         return _SafeStr_6569;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2502 = "_-52T"
 * @identifier _SafeCls_3104 = "_-du"
 * @identifier _SafeCls_3928 = "_-J2b"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5470 = "_-I19"
 * @identifier _SafeStr_6170 = "_-S1J"
 * @identifier _SafeStr_6569 = "_-kA"
 */
