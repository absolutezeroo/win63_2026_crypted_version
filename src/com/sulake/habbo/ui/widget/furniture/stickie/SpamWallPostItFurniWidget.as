package com.sulake.habbo.ui.widget.furniture.stickie
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.widget.events.RoomWidgetSpamWallPostItEditEvent;
   import com.sulake.habbo.ui.widget.events.RoomWidgetStickieDataUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetSpamWallPostItFinishEditingMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   
   public class SpamWallPostItFurniWidget extends StickieFurniWidget
   {
      
      private var _SafeStr_5184:String = "";
      
      public function SpamWallPostItFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null)
      {
         _windowName = "spamwall_postit_container";
         super(param1,param2,param3);
      }
      
      override public function dispose() : void
      {
         _SafeStr_4841 = -1;
         _SafeStr_5184 = "";
         super.dispose();
      }
      
      override public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
         param1.addEventListener("RWSWPUE_OPEN_EDITOR",onEditPostItRequest);
         super.registerUpdateEvents(param1);
      }
      
      override public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.removeEventListener("RWSWPUE_OPEN_EDITOR",onEditPostItRequest);
      }
      
      override protected function onObjectUpdate(param1:RoomWidgetStickieDataUpdateEvent) : void
      {
      }
      
      private function onEditPostItRequest(param1:RoomWidgetSpamWallPostItEditEvent) : void
      {
         hideInterface(false);
         _SafeStr_4841 = param1.objectId;
         _SafeStr_5184 = param1.location;
         _SafeStr_6938 = param1.objectType;
         _text = "";
         _SafeStr_5209 = "FFFF33";
         _SafeStr_4593 = true;
         showInterface();
      }
      
      override protected function sendUpdate() : void
      {
         var _loc1_:RoomWidgetSpamWallPostItFinishEditingMessage = null;
         if(_SafeStr_4841 != -1)
         {
            storeTextFromField();
            _SafeCls_51.log("Spamwall Post-It Widget Send Update");
            if(messageListener != null)
            {
               _loc1_ = new RoomWidgetSpamWallPostItFinishEditingMessage("RWSWPFEE_SEND_POSTIT_DATA",_SafeStr_4841,_SafeStr_5184,_text,_SafeStr_5209);
               messageListener.processWidgetMessage(_loc1_);
            }
            hideInterface(false);
         }
      }
      
      override protected function sendSetColor(param1:uint) : void
      {
         storeTextFromField();
         var _loc2_:String = param1.toString(16).toUpperCase();
         if(_loc2_.length > 6)
         {
            _loc2_ = _loc2_.slice(_loc2_.length - 6,_loc2_.length);
         }
         if(_loc2_ == _SafeStr_5209)
         {
            return;
         }
         _SafeStr_5209 = _loc2_;
         showInterface();
      }
      
      override protected function sendDelete() : void
      {
         hideInterface(false);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5184 = "_-KX"
 * @identifier _SafeStr_5209 = "_-OM"
 * @identifier _SafeStr_6938 = "_-a1k"
 */
