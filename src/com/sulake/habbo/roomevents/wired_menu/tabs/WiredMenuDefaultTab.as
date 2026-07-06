package com.sulake.habbo.roomevents.wired_menu.tabs
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   
   public class WiredMenuDefaultTab implements _SafeCls_2512
   {
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_4593:WiredMenuController;
      
      private var _container:_SafeCls_1828;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5514:Boolean;
      
      private var _SafeStr_5622:Boolean;
      
      private var _SafeStr_5835:Boolean;
      
      public function WiredMenuDefaultTab(param1:WiredMenuController, param2:_SafeCls_1828)
      {
         super();
         _SafeStr_4593 = param1;
         _container = param2;
         _messageEvents = new Vector.<IMessageEvent>(0);
         var _loc3_:_SafeCls_64 = this as _SafeCls_64;
         if(_loc3_ != null)
         {
            param1.context.registerUpdateReceiver(_loc3_,1);
         }
      }
      
      public function setTabActive() : void
      {
         _SafeStr_5514 = true;
      }
      
      public function setTabInactive() : void
      {
         _SafeStr_5514 = false;
      }
      
      public function startViewing() : void
      {
         _SafeStr_5622 = true;
      }
      
      public function stopViewing() : void
      {
         _SafeStr_5622 = false;
         if(_SafeStr_5835)
         {
            _SafeStr_4593.view.loadingContainer.visible = false;
         }
      }
      
      protected function updateLoadingState() : void
      {
         var _loc1_:Boolean = isDataReady();
         if(_SafeStr_5835 && _loc1_)
         {
            initializeInterface();
         }
         _SafeStr_5835 = !_loc1_;
         var _loc2_:_SafeCls_1828 = _SafeStr_4593.view.loadingContainer;
         if(_SafeStr_5622 && _loc2_.visible != _SafeStr_5835)
         {
            _loc2_.visible = _SafeStr_5835;
            controller.view.window.caption = controller.localizationManager.getLocalization(_SafeStr_5835 ? "wiredmenu.title.loading" : "wiredmenu.title");
         }
      }
      
      protected function isDataReady() : Boolean
      {
         return true;
      }
      
      protected function initializeInterface() : void
      {
      }
      
      public function get controller() : WiredMenuController
      {
         return _SafeStr_4593;
      }
      
      protected function get localization() : _SafeCls_85
      {
         return _SafeStr_4593.localizationManager;
      }
      
      protected function loc(param1:String) : String
      {
         return localization.getLocalization(param1,"");
      }
      
      public function get container() : _SafeCls_1828
      {
         return _container;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_5514;
      }
      
      public function get isViewing() : Boolean
      {
         return _SafeStr_5622;
      }
      
      public function get isLoading() : Boolean
      {
         return _SafeStr_5835;
      }
      
      protected function addMessageEvent(param1:IMessageEvent) : void
      {
         _messageEvents.push(param1);
         _SafeStr_4593.addMessageEvent(param1);
      }
      
      private function removeMessageEvents() : void
      {
         if(_messageEvents == null)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4593.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         removeMessageEvents();
         var _loc1_:_SafeCls_64 = this as _SafeCls_64;
         if(_loc1_ != null)
         {
            controller.context.removeUpdateReceiver(_loc1_);
         }
         _container = null;
         _SafeStr_4593 = null;
         _SafeStr_5514 = false;
         _SafeStr_5622 = false;
         _SafeStr_5835 = false;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function permissionsUpdated() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2512 = "_-c1l"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5514 = "_-I2z"
 * @identifier _SafeStr_5622 = "_-82Y"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_5835 = "_-j12"
 */
