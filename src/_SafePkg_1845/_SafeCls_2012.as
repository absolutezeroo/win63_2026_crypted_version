package _SafePkg_1845
{
   import _SafePkg_2008._SafeCls_2172;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2012
   {
      
      public static const _SafeStr_10742:int = 0;
      
      public static const _SafeStr_10881:int = 1;
      
      public static const _SafeStr_11693:int = 2;
      
      private var _searchCode:String;
      
      private var _text:String;
      
      private var _SafeStr_9180:int;
      
      private var _SafeStr_8925:Boolean;
      
      private var _viewMode:int;
      
      private var _guestRooms:Vector.<_SafeCls_2172>;
      
      public function _SafeCls_2012(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         _guestRooms = new Vector.<_SafeCls_2172>(0);
         super();
         _searchCode = param1.readString();
         _text = param1.readString();
         _SafeStr_9180 = param1.readInteger();
         _SafeStr_8925 = param1.readBoolean();
         _viewMode = param1.readInteger();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _guestRooms.push(new _SafeCls_2172(param1));
            _loc3_++;
         }
      }
      
      public function get guestRooms() : Vector.<_SafeCls_2172>
      {
         return _guestRooms;
      }
      
      public function get searchCode() : String
      {
         return _searchCode;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get actionAllowed() : int
      {
         return _SafeStr_9180;
      }
      
      public function get forceClosed() : Boolean
      {
         return _SafeStr_8925;
      }
      
      public function get viewMode() : int
      {
         return _viewMode;
      }
      
      public function set viewMode(param1:int) : void
      {
         _viewMode = param1;
      }
      
      public function findGuestRoom(param1:int) : _SafeCls_2172
      {
         for each(var _loc2_ in _guestRooms)
         {
            if(_loc2_.flatId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2012 = "_-N1i"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_8925 = "_-WT"
 * @identifier _SafeStr_9180 = "_-61s"
 * @identifier _SafeStr_10742 = "_-W2p"
 * @identifier _SafeStr_10881 = "_-1X"
 * @identifier _SafeStr_11693 = "_-M2z"
 */
