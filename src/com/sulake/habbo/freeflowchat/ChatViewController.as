package com.sulake.habbo.freeflowchat
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.freeflowchat.history.visualization.ChatHistoryTray;
   import com.sulake.habbo.freeflowchat.viewer.ChatFlowViewer;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Sprite;
   import flash.display.Stage;
   import flash.events.Event;
   
   public class ChatViewController implements _SafeCls_47
   {
      
      private var _rootDisplayObject:DisplayObjectContainer;
      
      private var _SafeStr_5066:Stage;
      
      private var _SafeStr_4617:HabboFreeFlowChat;
      
      private var _SafeStr_8527:ChatFlowViewer;
      
      private var _pulldown:ChatHistoryTray;
      
      private var _flowViewerDisplayObject:DisplayObject;
      
      private var _pulldownDisplayObject:DisplayObject;
      
      public function ChatViewController(param1:HabboFreeFlowChat, param2:ChatFlowViewer, param3:ChatHistoryTray)
      {
         super();
         _SafeStr_4617 = param1;
         _SafeStr_8527 = param2;
         _pulldown = param3;
         _flowViewerDisplayObject = _SafeStr_8527.rootDisplayObject;
         _pulldownDisplayObject = _pulldown.rootDisplayObject;
         _rootDisplayObject = new Sprite();
         _rootDisplayObject.addChild(_flowViewerDisplayObject);
         _rootDisplayObject.addChild(_pulldownDisplayObject);
         _rootDisplayObject.addEventListener("addedToStage",onAddedToStage);
      }
      
      public function dispose() : void
      {
         if(_rootDisplayObject)
         {
            if(_SafeStr_5066)
            {
               _SafeStr_5066.removeEventListener("resize",onStageResized);
            }
            _rootDisplayObject.removeChild(_pulldownDisplayObject);
            _rootDisplayObject.removeChild(_flowViewerDisplayObject);
            _rootDisplayObject.removeEventListener("addedToStage",onAddedToStage);
            _rootDisplayObject = null;
            _pulldownDisplayObject = null;
            _flowViewerDisplayObject = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _rootDisplayObject == null;
      }
      
      public function get rootDisplayObject() : DisplayObject
      {
         return _rootDisplayObject;
      }
      
      private function onAddedToStage(param1:Event) : void
      {
         _SafeStr_5066 = _rootDisplayObject.stage;
         _SafeStr_5066.addEventListener("resize",onStageResized);
         _pulldown.resize(_SafeStr_5066.stageWidth,_SafeStr_5066.stageHeight);
      }
      
      private function onStageResized(param1:Event) : void
      {
         _pulldown.resize(_SafeStr_5066.stageWidth,_SafeStr_5066.stageHeight);
         _SafeStr_8527.resize(_SafeStr_5066.stageWidth,_SafeStr_5066.stageHeight);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_5066 = "_-E2l"
 * @identifier _SafeStr_8527 = "_-y8"
 */
