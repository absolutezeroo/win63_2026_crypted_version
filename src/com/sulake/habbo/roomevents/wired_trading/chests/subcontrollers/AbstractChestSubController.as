package com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestWrapperView;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_2149;
   
   public class AbstractChestSubController implements _SafeCls_3430
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5744:_SafeCls_2149;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function AbstractChestSubController(param1:_SafeCls_2149)
      {
         super();
         _SafeStr_5744 = param1;
         _messageEvents = new Vector.<IMessageEvent>();
      }
      
      public function get parentController() : _SafeCls_2149
      {
         return _SafeStr_5744;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _SafeStr_5744.roomEvents;
      }
      
      public function localize(param1:String) : String
      {
         return localization.getLocalization(param1,param1);
      }
      
      public function get localization() : _SafeCls_85
      {
         return _SafeStr_5744.localization;
      }
      
      protected function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(param1);
         _SafeStr_5744.addMessageEvent(param1);
      }
      
      private function removeMessageEvents() : void
      {
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_5744.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function get canEdit() : Boolean
      {
         return wrapperView.canEdit;
      }
      
      public function get canRead() : Boolean
      {
         return wrapperView.canRead;
      }
      
      public function get canWithdraw() : Boolean
      {
         return wrapperView.canWithdraw;
      }
      
      public function get wrapperView() : WiredChestWrapperView
      {
         return _SafeStr_5744.chestWrapperView;
      }
      
      public function get viewingChestId() : int
      {
         return parentController.chestWrapperView.viewingChestId;
      }
      
      public function get type() : int
      {
         return -1;
      }
      
      public function get view() : _SafeCls_1828
      {
         return null;
      }
      
      public function get title() : String
      {
         return "";
      }
      
      public function get isEmpty() : Boolean
      {
         return true;
      }
      
      public function clear() : void
      {
      }
      
      public function get itemCount() : int
      {
         return 0;
      }
      
      public function updateUI() : void
      {
      }
      
      public function get allowResizing() : Boolean
      {
         return true;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         removeMessageEvents();
         _SafeStr_5744 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2149 = "_-iI"
 * @identifier _SafeCls_3430 = "_-D2P"
 * @identifier _SafeStr_5744 = "_-po"
 */
