package com.sulake.habbo.freeflowchat.history.visualization.entry
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import com.sulake.habbo.freeflowchat.data.ChatItem;
   import com.sulake.habbo.freeflowchat.history.visualization.enum._SafeCls_2520;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.text.TextField;
   
   public class ChatHistoryEntryBitmapBubble implements _SafeCls_2418
   {
      
      private var _bitmap:BitmapData;
      
      private var _overlap:Rectangle;
      
      private var _SafeStr_8298:int;
      
      private var _SafeStr_7616:int;
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_9090:Boolean;
      
      private var _userName:String;
      
      public function ChatHistoryEntryBitmapBubble(param1:ChatItem, param2:Boolean, param3:int, param4:String, param5:BitmapData, param6:Rectangle = null)
      {
         super();
         _overlap = param6;
         _SafeStr_8298 = param1.userId;
         _SafeStr_7616 = param3;
         _SafeStr_6722 = param1.roomId;
         var _loc7_:TextField = new TextField();
         _loc7_.defaultTextFormat = _SafeCls_2520.TEXT_FORMAT_TIMESTAMP;
         _loc7_.text = HabboFreeFlowChat.getTimeStampNow();
         _loc7_.thickness = -15;
         _loc7_.sharpness = 80;
         _loc7_.antiAliasType = "advanced";
         _loc7_.embedFonts = true;
         _loc7_.gridFitType = "pixel";
         var _loc9_:int = param5.height;
         var _loc10_:int = Math.max(3,3 + param6.top);
         _bitmap = new BitmapData(62 + param5.width,_loc9_,true,0);
         _bitmap.draw(_loc7_,new Matrix(1,0,0,1,0,_loc10_));
         _bitmap.copyPixels(param5,param5.rect,new Point(62,0));
         _SafeStr_9090 = param2;
         _userName = param4;
      }
      
      public function get bitmap() : BitmapData
      {
         return _bitmap;
      }
      
      public function get overlap() : Rectangle
      {
         return _overlap;
      }
      
      public function get userIndex() : int
      {
         return _SafeStr_8298;
      }
      
      public function get webId() : int
      {
         return _SafeStr_7616;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get canIgnore() : Boolean
      {
         return _SafeStr_9090;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2418 = "_-G1t"
 * @identifier _SafeCls_2520 = "_-U22"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7616 = "_-Y1L"
 * @identifier _SafeStr_8298 = "_-l1W"
 * @identifier _SafeStr_9090 = "_-q1a"
 */
