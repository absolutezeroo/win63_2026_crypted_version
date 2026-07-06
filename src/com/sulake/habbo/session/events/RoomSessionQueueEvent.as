package com.sulake.habbo.session.events
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionQueueEvent extends RoomSessionEvent
   {
      
      public static const QUEUE_STATUS:String = "RSQE_QUEUE_STATUS";
      
      public static const _SafeStr_11424:String = "c";
      
      public static const QUEUE_TYPE_NORMAL:String = "d";
      
      public static const _SafeStr_10491:int = 2;
      
      public static const _SafeStr_10459:int = 1;
      
      private var _name:String;
      
      private var _SafeStr_4743:int;
      
      private var _queues:_SafeCls_481;
      
      private var _SafeStr_5514:Boolean;
      
      private var _SafeStr_11148:String;
      
      public function RoomSessionQueueEvent(param1:IRoomSession, param2:String, param3:int, param4:Boolean = false, param5:Boolean = false, param6:Boolean = false)
      {
         super("RSQE_QUEUE_STATUS",param1,param5,param6);
         _name = param2;
         _SafeStr_4743 = param3;
         _queues = new _SafeCls_481();
         _SafeStr_5514 = param4;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_5514;
      }
      
      public function get queueSetName() : String
      {
         return _name;
      }
      
      public function get queueSetTarget() : int
      {
         return _SafeStr_4743;
      }
      
      public function get queueTypes() : Array
      {
         return _queues.getKeys();
      }
      
      public function getQueueSize(param1:String) : int
      {
         return _queues.getValue(param1);
      }
      
      public function addQueue(param1:String, param2:int) : void
      {
         _queues.add(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_5514 = "_-I2z"
 * @identifier _SafeStr_10459 = "_-C2D"
 * @identifier _SafeStr_10491 = "_-m1o"
 * @identifier _SafeStr_11148 = "_-n1J"
 * @identifier _SafeStr_11424 = "_-R14"
 */
