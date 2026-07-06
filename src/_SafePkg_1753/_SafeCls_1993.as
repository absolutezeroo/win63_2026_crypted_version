package _SafePkg_1753
{
   import _SafePkg_1992._SafeCls_1991;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1993 implements _SafeCls_1991, _SafeCls_47
   {
      
      private var _name:String;
      
      private var _SafeStr_7360:Vector.<_SafeCls_3685>;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_1993(param1:IMessageDataWrapper)
      {
         var _loc2_:int = 0;
         super();
         _SafeStr_7360 = new Vector.<_SafeCls_3685>();
         _name = param1.readString();
         var _loc3_:int = param1.readInteger();
         _loc2_ = 0;
         while(_loc2_ < _loc3_)
         {
            _SafeStr_7360.push(new _SafeCls_3685(param1));
            _loc2_++;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_7360 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get topics() : Vector.<_SafeCls_3685>
      {
         return _SafeStr_7360;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1991 = "_-5n"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_3685 = "_-g5"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_7360 = "_-q4"
 */
