package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2230 implements _SafeCls_47
   {
      
      private var _SafeStr_7119:Array;
      
      private var _SafeStr_7292:Array;
      
      private var _issues:Array;
      
      private var _SafeStr_9279:Boolean;
      
      private var _SafeStr_9600:Boolean;
      
      private var _SafeStr_9507:Boolean;
      
      private var _SafeStr_8790:Boolean;
      
      private var _SafeStr_9229:Boolean;
      
      private var _SafeStr_9535:Boolean;
      
      private var _SafeStr_9739:Boolean;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_2230(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         super();
         var _loc2_:_SafeCls_3702 = new _SafeCls_3702();
         _issues = [];
         _SafeStr_7119 = [];
         _SafeStr_7292 = [];
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            if(_loc2_.parse(param1))
            {
               _issues.push(_loc2_.issueData);
            }
            _loc4_++;
         }
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _SafeStr_7119.push(param1.readString());
            _loc4_++;
         }
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            param1.readString();
            _loc4_++;
         }
         _SafeStr_9279 = param1.readBoolean();
         _SafeStr_9600 = param1.readBoolean();
         _SafeStr_9507 = param1.readBoolean();
         _SafeStr_8790 = param1.readBoolean();
         _SafeStr_9229 = param1.readBoolean();
         _SafeStr_9535 = param1.readBoolean();
         _SafeStr_9739 = param1.readBoolean();
         _loc3_ = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _SafeStr_7292.push(param1.readString());
            _loc4_++;
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _SafeStr_7119 = null;
         _SafeStr_7292 = null;
         _issues = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get messageTemplates() : Array
      {
         return _SafeStr_7119;
      }
      
      public function get roomMessageTemplates() : Array
      {
         return _SafeStr_7292;
      }
      
      public function get issues() : Array
      {
         return _issues;
      }
      
      public function get cfhPermission() : Boolean
      {
         return _SafeStr_9279;
      }
      
      public function get chatlogsPermission() : Boolean
      {
         return _SafeStr_9600;
      }
      
      public function get alertPermission() : Boolean
      {
         return _SafeStr_9507;
      }
      
      public function get kickPermission() : Boolean
      {
         return _SafeStr_8790;
      }
      
      public function get banPermission() : Boolean
      {
         return _SafeStr_9229;
      }
      
      public function get roomAlertPermission() : Boolean
      {
         return _SafeStr_9535;
      }
      
      public function get roomKickPermission() : Boolean
      {
         return _SafeStr_9739;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2230 = "_-YN"
 * @identifier _SafeCls_3702 = "_-AH"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_7119 = "_-cT"
 * @identifier _SafeStr_7292 = "_-U27"
 * @identifier _SafeStr_8790 = "_-Q1v"
 * @identifier _SafeStr_9229 = "_-Q1r"
 * @identifier _SafeStr_9279 = "_-52q"
 * @identifier _SafeStr_9507 = "_-q1l"
 * @identifier _SafeStr_9535 = "_-dl"
 * @identifier _SafeStr_9600 = "_-M1m"
 * @identifier _SafeStr_9739 = "_-X2D"
 */
