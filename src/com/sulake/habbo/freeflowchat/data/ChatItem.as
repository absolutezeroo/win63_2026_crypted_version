package com.sulake.habbo.freeflowchat.data
{
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class ChatItem
   {
      
      private var _SafeStr_7929:int = 0;
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_6722:int = 0;
      
      private var _text:String = "";
      
      private var _SafeStr_8973:int = 0;
      
      private var _SafeStr_7099:Array;
      
      private var _style:int;
      
      private var _SafeStr_9450:IVector3d;
      
      private var _forcedColor:*;
      
      private var _SafeStr_9998:*;
      
      private var _SafeStr_10127:String;
      
      private var _forcedUserName:String;
      
      private var _SafeStr_5176:int;
      
      public function ChatItem(param1:RoomSessionChatEvent, param2:int, param3:IVector3d = null, param4:int = 0, param5:* = null, param6:* = null, param7:String = null, param8:String = null)
      {
         super();
         _SafeStr_7929 = param2;
         _SafeStr_9450 = param3 != null ? new Vector3d(param3.x,param3.y,param3.z) : null;
         _SafeStr_5971 = param1.userId;
         if(param1.session)
         {
            _SafeStr_6722 = param1.session.roomId;
         }
         else
         {
            _SafeStr_6722 = 1;
         }
         _text = param1.text;
         _SafeStr_8973 = param1.chatType;
         _style = param1.style;
         _SafeStr_7099 = new Array(param1.links);
         _forcedColor = param6;
         _SafeStr_9998 = param5;
         _SafeStr_10127 = param7;
         _forcedUserName = param8;
         _SafeStr_5176 = param4;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get chatType() : int
      {
         return _SafeStr_8973;
      }
      
      public function get links() : Array
      {
         return _SafeStr_7099;
      }
      
      public function get style() : int
      {
         return _style;
      }
      
      public function get timeStamp() : uint
      {
         return _SafeStr_7929;
      }
      
      public function get userLocation() : IVector3d
      {
         return _SafeStr_9450;
      }
      
      public function get forcedColor() : *
      {
         return _forcedColor;
      }
      
      public function get forcedScreenLocation() : *
      {
         return _SafeStr_9998;
      }
      
      public function get forcedFigure() : String
      {
         return _SafeStr_10127;
      }
      
      public function get forcedUserName() : String
      {
         return _forcedUserName;
      }
      
      public function get extraParam() : int
      {
         return _SafeStr_5176;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function set style(param1:int) : void
      {
         _style = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5176 = "_-oM"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7099 = "_-a1v"
 * @identifier _SafeStr_7929 = "_-U2S"
 * @identifier _SafeStr_8973 = "_-M2Q"
 * @identifier _SafeStr_9450 = "_-p1c"
 * @identifier _SafeStr_9998 = "_-Oa"
 * @identifier _SafeStr_10127 = "_-N2C"
 */
