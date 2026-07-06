package com.sulake.habbo.roomevents
{
   import _SafePkg_1731._SafeCls_1876;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_1820._SafeCls_1819;
   import _SafePkg_2102._SafeCls_3092;
   import _SafePkg_2184._SafeCls_3811;
   import _SafePkg_1708._SafeCls_1924;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2398;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2958;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3130;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3210;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3224;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3199;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3178;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3816;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2636;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2464;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_3832;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_3966;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3553;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3163;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3825;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3242;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_2705;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_2993;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3804;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3324;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents._SafeCls_3786;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951 implements _SafeCls_47
   {
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function _SafeCls_1951(param1:HabboUserDefinedRoomEvents)
      {
         super();
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>(0);
         var _loc2_:_SafeCls_73 = _roomEvents.communication;
         addMessageEvent(new _SafeCls_3199(onVariable));
         addMessageEvent(new _SafeCls_3224(onTrigger));
         addMessageEvent(new _SafeCls_3178(onCondition));
         addMessageEvent(new _SafeCls_2398(onValidationError));
         addMessageEvent(new _SafeCls_1876(onGuildMemberships));
         addMessageEvent(new _SafeCls_3092(onObjectRemove));
         addMessageEvent(new _SafeCls_3130(onAddon));
         addMessageEvent(new _SafeCls_2464(onOpen));
         addMessageEvent(new _SafeCls_1924(onUserObject));
         addMessageEvent(new _SafeCls_1928(onRoomExit));
         addMessageEvent(new _SafeCls_3816(onAction));
         addMessageEvent(new _SafeCls_2958(onSaveSuccess));
         addMessageEvent(new _SafeCls_3832(onRewardFailed));
         addMessageEvent(new _SafeCls_2636(onSelector));
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(_roomEvents.communication.addHabboConnectionMessageEvent(param1));
      }
      
      private function onOpen(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2993 = (param1 as _SafeCls_2464).getParser();
         _roomEvents.send(new _SafeCls_3966(_loc2_.stuffId));
      }
      
      private function onTrigger(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3804 = (param1 as _SafeCls_3224).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onAction(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3825 = (param1 as _SafeCls_3816).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onCondition(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3786 = (param1 as _SafeCls_3178).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onAddon(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3163 = (param1 as _SafeCls_3130).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onVariable(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2705 = (param1 as _SafeCls_3199).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onSelector(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3553 = (param1 as _SafeCls_2636).getParser();
         _roomEvents.wiredCtrl.prepareForUpdate(_loc2_.def);
      }
      
      private function onUserObject(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1819 = (param1 as _SafeCls_1924).getParser();
         _roomEvents.userName = _loc2_.name;
      }
      
      private function onRoomExit(param1:IMessageEvent) : void
      {
         _roomEvents.wiredCtrl.close();
      }
      
      private function onObjectRemove(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3811 = (param1 as _SafeCls_3092).getParser();
         _SafeCls_51.log("Received object remove event: " + _loc2_.id + ", " + _loc2_.isExpired);
         _roomEvents.wiredCtrl.stuffRemoved(_loc2_.id);
      }
      
      private function onRewardFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3242 = _SafeCls_3832(param1).getParser();
         if(_loc2_.reason == 6)
         {
            _roomEvents.windowManager.alert(_roomEvents.localization.getLocalization("wiredfurni.rewardsuccess.title"),_roomEvents.localization.getLocalization("wiredfurni.rewardsuccess.body"),0,null);
         }
         else if(_loc2_.reason == 7)
         {
            _roomEvents.windowManager.alert(_roomEvents.localization.getLocalization("wiredfurni.badgereceived.title"),_roomEvents.localization.getLocalization("wiredfurni.badgereceived.body"),0,null);
         }
         else
         {
            _roomEvents.windowManager.alert(_roomEvents.localization.getLocalization("wiredfurni.rewardfailed.title"),_roomEvents.localization.getLocalization("wiredfurni.rewardfailed.reason." + _loc2_.reason),0,null);
         }
      }
      
      private function onValidationError(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3324 = _SafeCls_2398(param1).getParser();
         var _loc6_:_SafeCls_481 = new _SafeCls_481();
         for each(var _loc5_ in _loc3_.parameters)
         {
            _loc6_.add(_loc5_.key,_loc5_.value);
         }
         var _loc2_:String = _roomEvents.localization.getLocalizationWithParamMap(_loc3_.localizationKey,_loc3_.localizationKey,_loc6_);
         var _loc4_:String = _roomEvents.localization.getLocalization("wiredfurni.error.title","Update failed");
         _roomEvents.windowManager.alert(_loc4_,_loc2_,0,null);
         _roomEvents.wiredCtrl.onSaveFailure();
      }
      
      private function onSaveSuccess(param1:IMessageEvent) : void
      {
         _roomEvents.wiredCtrl.onSaveSuccess();
      }
      
      private function onGuildMemberships(param1:_SafeCls_1876) : void
      {
         _roomEvents.wiredCtrl.onGuildMemberships(param1);
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         var _loc2_:_SafeCls_73 = _roomEvents.communication;
         if(_messageEvents != null && _loc2_ != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _loc2_.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         _roomEvents = null;
      }
      
      public function get disposed() : Boolean
      {
         return _roomEvents == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1819 = "_-5g"
 * @identifier _SafeCls_1876 = "_-x5"
 * @identifier _SafeCls_1924 = "_-B13"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2398 = "_-3k"
 * @identifier _SafeCls_2464 = "_-th"
 * @identifier _SafeCls_2636 = "_-op"
 * @identifier _SafeCls_2705 = "_-U28"
 * @identifier _SafeCls_2958 = "_-4X"
 * @identifier _SafeCls_2993 = "_-f1s"
 * @identifier _SafeCls_3092 = "_-Uv"
 * @identifier _SafeCls_3130 = "_-52"
 * @identifier _SafeCls_3163 = "_-5j"
 * @identifier _SafeCls_3178 = "_-T2H"
 * @identifier _SafeCls_3199 = "_-OG"
 * @identifier _SafeCls_3210 = "_-71G"
 * @identifier _SafeCls_3224 = "_-B1S"
 * @identifier _SafeCls_3242 = "_-Td"
 * @identifier _SafeCls_3324 = "_-of"
 * @identifier _SafeCls_3553 = "_-115"
 * @identifier _SafeCls_3786 = "_-sk"
 * @identifier _SafeCls_3804 = "_-gV"
 * @identifier _SafeCls_3811 = "_-Fj"
 * @identifier _SafeCls_3816 = "_-ak"
 * @identifier _SafeCls_3825 = "_-K1C"
 * @identifier _SafeCls_3832 = "_-w1s"
 * @identifier _SafeCls_3966 = "_-32U"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 */
