package com.sulake.habbo.roomevents.wired_trading.chests
{
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers._SafeCls_3430;
   import com.sulake.habbo.session.ISessionDataManager;
   
   public interface _SafeCls_2149
   {
      
      function addMessageEvent(param1:IMessageEvent) : void;
      
      function removeMessageEvent(param1:IMessageEvent) : void;
      
      function send(param1:IMessageComposer) : void;
      
      function get roomEvents() : HabboUserDefinedRoomEvents;
      
      function get localization() : _SafeCls_85;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function setClosedStatus() : void;
      
      function setOpeningStatus(param1:int) : void;
      
      function setOpenStatus(param1:int, param2:_SafeCls_3430) : void;
      
      function get status() : int;
      
      function get chestWrapperView() : WiredChestWrapperView;
      
      function get activeChestId() : int;
      
      function get requestedChestId() : int;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2149 = "_-iI"
 * @identifier _SafeCls_3430 = "_-D2P"
 */
