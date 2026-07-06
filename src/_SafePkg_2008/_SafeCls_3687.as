package _SafePkg_2008
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.runtime._SafeCls_47;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3687 implements _SafeCls_47
   {
      
      private var _SafeStr_8921:int;
      
      private var _SafeStr_10026:int;
      
      private var _SafeStr_9265:String;
      
      private var _flatId:int;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_9618:int;
      
      private var _SafeStr_8913:String;
      
      private var _SafeStr_9653:String;
      
      private var _creationTime:String;
      
      private var _SafeStr_9044:Date;
      
      private var _disposed:Boolean;
      
      public function _SafeCls_3687(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_8921 = param1.readInteger();
         _SafeStr_10026 = param1.readInteger();
         _SafeStr_9265 = param1.readString();
         _flatId = param1.readInteger();
         _SafeStr_9618 = param1.readInteger();
         _SafeStr_8913 = param1.readString();
         _SafeStr_9653 = param1.readString();
         var _loc8_:int = param1.readInteger();
         var _loc5_:int = param1.readInteger();
         var _loc9_:Date = new Date();
         var _loc3_:Number = _loc9_.getTime();
         var _loc2_:Number = _loc8_ * 60 * 1000;
         _loc3_ -= _loc2_;
         var _loc6_:Date = new Date(_loc3_);
         _creationTime = _loc6_.date + "-" + _loc6_.month + "-" + _loc6_.fullYear + " " + _loc6_.hours + ":" + _loc6_.minutes;
         var _loc7_:Number = _loc9_.getTime();
         var _loc4_:Number = _loc5_ * 60 * 1000;
         _loc7_ += _loc4_;
         _SafeStr_9044 = new Date(_loc7_);
         _SafeStr_7619 = param1.readInteger();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get adId() : int
      {
         return _SafeStr_8921;
      }
      
      public function get ownerAvatarId() : int
      {
         return _SafeStr_10026;
      }
      
      public function get ownerAvatarName() : String
      {
         return _SafeStr_9265;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get eventType() : int
      {
         return _SafeStr_9618;
      }
      
      public function get eventName() : String
      {
         return _SafeStr_8913;
      }
      
      public function get eventDescription() : String
      {
         return _SafeStr_9653;
      }
      
      public function get creationTime() : String
      {
         return _creationTime;
      }
      
      public function get expirationDate() : Date
      {
         return _SafeStr_9044;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_3687 = "_-G16"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_8913 = "_-l1e"
 * @identifier _SafeStr_8921 = "_-g17"
 * @identifier _SafeStr_9044 = "_-k1I"
 * @identifier _SafeStr_9265 = "_-Y2E"
 * @identifier _SafeStr_9618 = "_-O2d"
 * @identifier _SafeStr_9653 = "_-c18"
 * @identifier _SafeStr_10026 = "_-X2A"
 */
