package com.sulake.habbo.ui.widget.friendrequest
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFriendRequestUpdateEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUserLocationUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFriendRequestMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetGetObjectLocationMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetOpenProfileMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class FriendRequestWidget extends RoomWidgetBase implements _SafeCls_64
   {
      
      private var _SafeStr_4617:_SafeCls_50;
      
      private var _SafeStr_5001:_SafeCls_481;
      
      public function FriendRequestWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_50)
      {
         super(param1,param2,param3,param4);
         _SafeStr_4617 = param5;
         _SafeStr_5001 = new _SafeCls_481();
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_4617)
         {
            _SafeStr_4617.removeUpdateReceiver(this);
            _SafeStr_4617 = null;
         }
         if(_SafeStr_5001)
         {
            for each(var _loc1_ in _SafeStr_5001)
            {
               _loc1_.dispose();
               _loc1_ = null;
            }
            _SafeStr_5001.dispose();
            _SafeStr_5001 = null;
         }
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         if(!param1)
         {
            return;
         }
         param1.addEventListener("RWFRUE_SHOW_FRIEND_REQUEST",eventHandler);
         param1.addEventListener("RWFRUE_HIDE_FRIEND_REQUEST",eventHandler);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWFRUE_SHOW_FRIEND_REQUEST",eventHandler);
         param1.removeEventListener("RWFRUE_HIDE_FRIEND_REQUEST",eventHandler);
      }
      
      private function eventHandler(param1:RoomWidgetFriendRequestUpdateEvent) : void
      {
         if(!param1)
         {
            return;
         }
         switch(param1.type)
         {
            case "RWFRUE_SHOW_FRIEND_REQUEST":
               addRequest(param1.requestId,new FriendRequestDialog(this,param1.requestId,param1.userId,param1.userName));
               break;
            case "RWFRUE_HIDE_FRIEND_REQUEST":
               removeRequest(param1.requestId);
         }
         checkUpdateNeed();
      }
      
      public function checkUpdateNeed() : void
      {
         if(!_SafeStr_4617)
         {
            return;
         }
         if(_SafeStr_5001 && _SafeStr_5001.length > 0)
         {
            _SafeStr_4617.registerUpdateReceiver(this,10);
         }
         else
         {
            _SafeStr_4617.removeUpdateReceiver(this);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:RoomWidgetUserLocationUpdateEvent = null;
         if(!_SafeStr_5001)
         {
            return;
         }
         for each(var _loc2_ in _SafeStr_5001)
         {
            if(_loc2_)
            {
               _loc3_ = messageListener.processWidgetMessage(new RoomWidgetGetObjectLocationMessage("RWGOI_MESSAGE_GET_OBJECT_LOCATION",_loc2_.userId,1)) as RoomWidgetUserLocationUpdateEvent;
               if(_loc3_)
               {
                  _loc2_.targetRect = _loc3_.rectangle;
               }
            }
         }
      }
      
      public function acceptRequest(param1:int) : void
      {
         if(!messageListener)
         {
            return;
         }
         messageListener.processWidgetMessage(new RoomWidgetFriendRequestMessage("RWFRM_ACCEPT",param1));
         removeRequest(param1);
      }
      
      public function declineRequest(param1:int) : void
      {
         if(!messageListener)
         {
            return;
         }
         messageListener.processWidgetMessage(new RoomWidgetFriendRequestMessage("RWFRM_DECLINE",param1));
         removeRequest(param1);
      }
      
      public function ignoreRequest(param1:int) : void
      {
         removeRequest(param1);
      }
      
      private function addRequest(param1:int, param2:FriendRequestDialog) : void
      {
         if(!_SafeStr_5001 || !param2)
         {
            return;
         }
         _SafeStr_5001.add(param1,param2);
      }
      
      private function removeRequest(param1:int) : void
      {
         if(!_SafeStr_5001)
         {
            return;
         }
         var _loc2_:FriendRequestDialog = _SafeStr_5001.getValue(param1) as FriendRequestDialog;
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_5001.remove(param1);
         _loc2_.dispose();
         checkUpdateNeed();
      }
      
      public function showProfile(param1:int, param2:String) : void
      {
         messageListener.processWidgetMessage(new RoomWidgetOpenProfileMessage("RWOPEM_OPEN_USER_PROFILE",param1,param2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_5001 = "_-51x"
 */
