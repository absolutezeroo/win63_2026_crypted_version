package com.sulake.habbo.ui
{
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.habbo.avatar._SafeCls_68;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.game._SafeCls_60;
   import com.sulake.habbo.groups._SafeCls_92;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.messenger._SafeCls_96;
   import com.sulake.habbo.moderation.IHabboModeration;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.quest._SafeCls_75;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.ui.widget.events.RoomWidgetUpdateEvent;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import flash.events.IEventDispatcher;
   import flash.geom.Rectangle;
   
   public interface IRoomWidgetHandlerContainer
   {
      
      function get habboTracking() : _SafeCls_72;
      
      function get roomSession() : IRoomSession;
      
      function get sessionDataManager() : ISessionDataManager;
      
      function get events() : IEventDispatcher;
      
      function get roomEngine() : IRoomEngine;
      
      function get friendList() : _SafeCls_66;
      
      function get avatarRenderManager() : _SafeCls_581;
      
      function get inventory() : _SafeCls_588;
      
      function get toolbar() : IHabboToolbar;
      
      function get navigator() : _SafeCls_93;
      
      function get habboGroupsManager() : _SafeCls_92;
      
      function get roomWidgetFactory() : IRoomWidgetFactory;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get avatarEditor() : _SafeCls_68;
      
      function get catalog() : IHabboCatalog;
      
      function get localization() : _SafeCls_85;
      
      function get habboHelp() : IHabboHelp;
      
      function get config() : _SafeCls_49;
      
      function get soundManager() : _SafeCls_95;
      
      function get messenger() : _SafeCls_96;
      
      function get moderation() : IHabboModeration;
      
      function get windowManager() : _SafeCls_63;
      
      function get userDefinedRoomEvents() : IHabboUserDefinedRoomEvents;
      
      function get connection() : IConnection;
      
      function get gameManager() : _SafeCls_60;
      
      function get questEngine() : _SafeCls_75;
      
      function get freeFlowChat() : _SafeCls_70;
      
      function get layoutManager() : _SafeCls_2850;
      
      function setRoomViewColor(param1:uint, param2:int) : void;
      
      function getFirstCanvasId() : int;
      
      function getRoomViewRect() : Rectangle;
      
      function processWidgetMessage(param1:RoomWidgetMessage) : RoomWidgetUpdateEvent;
      
      function addUpdateListener(param1:IRoomWidgetHandler) : void;
      
      function removeUpdateListener(param1:IRoomWidgetHandler) : void;
      
      function isOwnerOfFurniture(param1:IRoomObject) : Boolean;
      
      function getFurnitureOwnerId(param1:IRoomObject) : int;
      
      function isOwnerOfPet(param1:_SafeCls_1826) : Boolean;
      
      function setRoomBackgroundColor(param1:int, param2:int, param3:int) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_60 = "_-io"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_68 = "_-AR"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_75 = "_-MC"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_92 = "_-m0"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_96 = "_-Nn"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_2850 = "_-Io"
 */
