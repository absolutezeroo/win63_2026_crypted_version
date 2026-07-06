package com.sulake.habbo.session.handler
{
   import _SafePkg_2437._SafeCls_2694;
   import _SafePkg_2437._SafeCls_3980;
   import _SafePkg_2942._SafeCls_3521;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.session.IRoomHandlerListener;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionDimmerPresetsEvent;
   
   public class RoomDimmerPresetsHandler extends BaseHandler
   {
      
      public function RoomDimmerPresetsHandler(param1:IConnection, param2:IRoomHandlerListener)
      {
         super(param1,param2);
         if(param1 == null)
         {
            return;
         }
         param1.addMessageEvent(new _SafeCls_3980(onRoomDimmerPresets));
      }
      
      private function onRoomDimmerPresets(param1:IMessageEvent) : void
      {
         var _loc4_:int = 0;
         var _loc6_:_SafeCls_2694 = null;
         var _loc5_:_SafeCls_3980 = param1 as _SafeCls_3980;
         if(_loc5_ == null || _loc5_.getParser() == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3521 = _loc5_.getParser();
         var _loc3_:IRoomSession = listener.getSession(_SafeStr_4591);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc7_:RoomSessionDimmerPresetsEvent = new RoomSessionDimmerPresetsEvent("RSDPE_PRESETS",_loc3_);
         _loc7_.selectedPresetId = _loc2_.selectedPresetId;
         _loc7_.itemId = _loc2_.itemId;
         _loc7_.isOn = _loc2_.isOn;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.presetCount)
         {
            _loc6_ = _loc2_.getPreset(_loc4_);
            if(_loc6_ != null)
            {
               _loc7_.storePreset(_loc6_.id,_loc6_.type,_loc6_.color,_loc6_.light);
            }
            _loc4_++;
         }
         if(listener && listener.events)
         {
            listener.events.dispatchEvent(_loc7_);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2694 = "_-D1h"
 * @identifier _SafeCls_3521 = "_-91A"
 * @identifier _SafeCls_3980 = "_-x1u"
 * @identifier _SafePkg_2437 = "_-F1b"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4591 = "_-Ce"
 */
