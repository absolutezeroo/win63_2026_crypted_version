package com.sulake.habbo.freeflowchat.history.visualization
{
   import com.sulake.habbo.freeflowchat.HabboFreeFlowChat;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Rectangle;
   
   public class ChatHistoryScrollBar
   {
      
      public static const RIGHT_MARGIN:int = 0;
      
      private var _SafeStr_4934:ChatHistoryScrollView;
      
      private var _displayObject:Sprite;
      
      private var _background:Sprite;
      
      private var _SafeStr_5102:Sprite;
      
      private var _SafeStr_8511:int;
      
      private var _SafeStr_9804:int;
      
      private var _SafeStr_5066:Stage;
      
      public function ChatHistoryScrollBar(param1:ChatHistoryScrollView, param2:HabboFreeFlowChat)
      {
         super();
         _SafeStr_4934 = param1;
         _SafeStr_5102 = HabboFreeFlowChat.create9SliceSprite(new Rectangle(2,2,1,1),param2.assets.getAssetByName("scrollbar_thumb").content as BitmapData);
         _SafeStr_5102.x = 2;
         _SafeStr_5102.y = 2;
         _background = HabboFreeFlowChat.create9SliceSprite(new Rectangle(2,2,5,5),param2.assets.getAssetByName("scrollbar_back").content as BitmapData);
         _displayObject = new Sprite();
         _displayObject.addChild(_background);
         _displayObject.addChild(_SafeStr_5102);
         _SafeStr_5102.addEventListener("addedToStage",onAddedToStage);
         _SafeStr_5102.addEventListener("removedFromStage",onRemovedFromStage);
         _SafeStr_5102.addEventListener("mouseDown",mouseDownEventHandler);
      }
      
      public function set height(param1:int) : void
      {
         _background.height = param1;
         updateThumbTrack();
      }
      
      public function get displayObject() : Sprite
      {
         return _displayObject;
      }
      
      public function updateThumbTrack() : void
      {
         if(_SafeStr_4934.bufferHeight <= 0)
         {
            _SafeStr_5102.height = Math.max(5,_background.height - 4);
            _SafeStr_5102.y = 2;
            return;
         }
         var _loc1_:int = _SafeStr_4934.topY + (_SafeStr_4934.viewPort.height - _background.height);
         _SafeStr_5102.height = Math.min(_background.height - 4,Math.max(5,int((_background.height - 4) * (_background.height / _SafeStr_4934.bufferHeight))));
         _SafeStr_5102.y = Math.min(_background.height - 2 - _SafeStr_5102.height,Math.max(2,int((_background.height - 4) * (Math.max(1,_loc1_) / _SafeStr_4934.bufferHeight) - _SafeStr_5102.height / 2)));
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         _SafeStr_5066 = _SafeStr_5102.stage;
      }
      
      private function onRemovedFromStage(param1:Event) : void
      {
         _SafeStr_5066 = null;
      }
      
      private function mouseDownEventHandler(param1:Event) : void
      {
         _SafeStr_8511 = MouseEvent(param1).stageY;
         _SafeStr_9804 = _SafeStr_4934.topY;
         _SafeStr_4934.beginUserScrollInteraction();
         _SafeStr_5066.addEventListener("mouseUp",mouseDragEventHandler);
         _SafeStr_5066.addEventListener("mouseMove",mouseDragEventHandler);
         param1.stopImmediatePropagation();
      }
      
      private function mouseDragEventHandler(param1:Event) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:int = 0;
         var _loc3_:MouseEvent = MouseEvent(param1);
         switch(_loc3_.type)
         {
            case "mouseMove":
               _loc4_ = _SafeStr_4934.bufferHeight / _background.height;
               _loc2_ = (_loc3_.stageY - _SafeStr_8511) * _loc4_;
               _SafeStr_4934.topY = _SafeStr_9804 + _loc2_;
               break;
            case "mouseUp":
               endScroll();
         }
         param1.stopImmediatePropagation();
      }
      
      public function endScroll() : void
      {
         cancelScroll();
         _SafeStr_4934.startSpringbackIfNeeded();
      }
      
      public function cancelScroll() : void
      {
         if(_SafeStr_5066)
         {
            _SafeStr_5066.removeEventListener("mouseUp",mouseDragEventHandler);
            _SafeStr_5066.removeEventListener("mouseMove",mouseDragEventHandler);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4934 = "_-FQ"
 * @identifier _SafeStr_5066 = "_-E2l"
 * @identifier _SafeStr_5102 = "_-ZX"
 * @identifier _SafeStr_8511 = "_-gT"
 * @identifier _SafeStr_9804 = "_-F1K"
 */
