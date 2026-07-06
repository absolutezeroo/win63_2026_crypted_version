package com.sulake.habbo.ui.handler
{
   import _SafePkg_2437._SafeCls_3830;
   import _SafePkg_2609._SafeCls_3639;
   import _SafePkg_2942._SafeCls_4325;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSpamWallPostItEditEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetSpamWallPostItFinishEditingMessage;
   import flash.events.Event;
   
   public class SpamWallPostItWidgetHandler implements IRoomWidgetHandler
   {
      
      private var _disposed:Boolean = false;
      
      private var _container:IRoomWidgetHandlerContainer;
      
      private var _SafeStr_4568:IConnection = null;
      
      private var _SafeStr_8493:IMessageEvent;
      
      public function SpamWallPostItWidgetHandler()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get type() : String
      {
         return "RWE_SPAMWALL_POSTIT_WIDGET";
      }
      
      public function set container(param1:IRoomWidgetHandlerContainer) : void
      {
         _container = param1;
      }
      
      public function set connection(param1:IConnection) : void
      {
         _SafeStr_8493 = new _SafeCls_3830(onSpamWallPostItRequest);
         _SafeStr_4568 = param1;
         _SafeStr_4568.addMessageEvent(_SafeStr_8493);
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _SafeStr_4568.removeMessageEvent(_SafeStr_8493);
            _SafeStr_4568 = null;
         }
      }
      
      private function onSpamWallPostItRequest(param1:_SafeCls_3830) : void
      {
         var _loc7_:String = null;
         if(param1 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_4325 = param1.getParser();
         var _loc2_:int = _loc5_.itemId;
         var _loc6_:String = _loc5_.location;
         var _loc3_:String = "post_it";
         var _loc4_:_SafeCls_2039 = null;
         if(_container.inventory != null)
         {
            _loc4_ = _container.inventory.getWallItemById(_loc2_);
         }
         if(_loc4_ != null && _container.roomEngine != null)
         {
            _loc7_ = _container.roomEngine.getWallItemType(_loc4_.type);
            if(_loc7_.match("post_it_"))
            {
               _loc3_ = _loc7_;
            }
         }
         if(_container != null)
         {
            if(_container.events != null)
            {
               _container.events.dispatchEvent(new RoomWidgetSpamWallPostItEditEvent("RWSWPUE_OPEN_EDITOR",_loc2_,_loc6_,_loc3_));
            }
         }
      }
      
      public function getWidgetMessages() : Array
      {
         return ["RWSWPUE_OPEN_EDITOR","RWSWPFEE_SEND_POSTIT_DATA"];
      }
      
      public function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent
      {
         var _loc2_:RoomWidgetSpamWallPostItFinishEditingMessage = null;
         var _loc3_:_SafeCls_3639 = null;
         var _loc4_:String = param1.type;
         if("RWSWPFEE_SEND_POSTIT_DATA" === _loc4_)
         {
            _loc2_ = param1 as RoomWidgetSpamWallPostItFinishEditingMessage;
            if(_loc2_ != null)
            {
               if(_SafeStr_4568 != null)
               {
                  _loc3_ = new _SafeCls_3639(_loc2_.objectId,_loc2_.location,_loc2_.colorHex,_loc2_.text);
                  _SafeStr_4568.send(_loc3_);
               }
            }
         }
         return null;
      }
      
      public function getProcessedEvents() : Array
      {
         return [];
      }
      
      public function processEvent(param1:Event) : void
      {
      }
      
      public function update() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_3639 = "_-Vz"
 * @identifier _SafeCls_3830 = "_-tQ"
 * @identifier _SafeCls_4325 = "_-E1g"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_8493 = "_-I1f"
 */
