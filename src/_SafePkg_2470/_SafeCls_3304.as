package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3304 extends _SafeCls_3303
   {
      
      private var _SafeStr_6877:int;
      
      private var _SafeStr_6677:int;
      
      private var _SafeStr_7723:int;
      
      private var _SafeStr_8299:int;
      
      private var _SafeStr_9380:String;
      
      private var _SafeStr_9427:String;
      
      private var _SafeStr_8798:String;
      
      private var _SafeStr_9330:String;
      
      private var _SafeStr_10270:String;
      
      private var _SafeStr_10268:Boolean;
      
      private var _SafeStr_10249:Boolean;
      
      public function _SafeCls_3304()
      {
         super();
      }
      
      public static function readFromMessage(param1:IMessageDataWrapper) : _SafeCls_3304
      {
         var _loc2_:_SafeCls_3304 = new _SafeCls_3304();
         _SafeCls_3303.fillFromMessage(_loc2_,param1);
         _loc2_._SafeStr_6877 = param1.readInteger();
         _loc2_._SafeStr_6677 = param1.readInteger();
         _loc2_._SafeStr_7723 = param1.readInteger();
         _loc2_._SafeStr_8299 = param1.readInteger();
         _loc2_._SafeStr_9380 = param1.readString();
         _loc2_._SafeStr_9427 = param1.readString();
         _loc2_._SafeStr_8798 = param1.readString();
         _loc2_._SafeStr_9330 = param1.readString();
         _loc2_._SafeStr_10270 = param1.readString();
         _loc2_._SafeStr_10268 = param1.readBoolean();
         _loc2_._SafeStr_10249 = param1.readBoolean();
         return _loc2_;
      }
      
      public function get readPermissions() : int
      {
         return _SafeStr_6877;
      }
      
      public function get postMessagePermissions() : int
      {
         return _SafeStr_6677;
      }
      
      public function get postThreadPermissions() : int
      {
         return _SafeStr_7723;
      }
      
      public function get moderatePermissions() : int
      {
         return _SafeStr_8299;
      }
      
      public function get canRead() : Boolean
      {
         return _SafeStr_9380.length == 0;
      }
      
      public function get canReport() : Boolean
      {
         return true;
      }
      
      public function get canPostMessage() : Boolean
      {
         return _SafeStr_9427.length == 0;
      }
      
      public function get canPostThread() : Boolean
      {
         return _SafeStr_8798.length == 0;
      }
      
      public function get canModerate() : Boolean
      {
         return _SafeStr_9330.length == 0;
      }
      
      public function get canChangeSettings() : Boolean
      {
         return _SafeStr_10268;
      }
      
      public function get isStaff() : Boolean
      {
         return _SafeStr_10249;
      }
      
      public function get readPermissionError() : String
      {
         return _SafeStr_9380;
      }
      
      public function get postMessagePermissionError() : String
      {
         return _SafeStr_9427;
      }
      
      public function get postThreadPermissionError() : String
      {
         return _SafeStr_8798;
      }
      
      public function get moderatePermissionError() : String
      {
         return _SafeStr_9330;
      }
      
      public function get reportPermissionError() : String
      {
         return _SafeStr_10270;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_6677 = "_-W2x"
 * @identifier _SafeStr_6877 = "_-S7"
 * @identifier _SafeStr_7723 = "_-8c"
 * @identifier _SafeStr_8299 = "_-q14"
 * @identifier _SafeStr_8798 = "_-UM"
 * @identifier _SafeStr_9330 = "_-hF"
 * @identifier _SafeStr_9380 = "_-2o"
 * @identifier _SafeStr_9427 = "_-z1Y"
 * @identifier _SafeStr_10249 = "_-62L"
 * @identifier _SafeStr_10268 = "_-Z2t"
 * @identifier _SafeStr_10270 = "_-Tz"
 */
