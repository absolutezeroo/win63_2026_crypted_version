package com.sulake.habbo.help
{
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_2970._SafeCls_2969;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.help.guidehelp.GuideSessionController;
   import com.sulake.habbo.help.guidehelp.HelpController;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GuideHelpManager implements _SafeCls_47
   {
      
      private var _habboHelp:HabboHelp;
      
      private var _SafeStr_6383:HelpController;
      
      private var _SafeStr_6054:GuideSessionController;
      
      private var _SafeStr_6852:ChatReviewReporterFeedbackCtrl;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_9610:Boolean;
      
      private var _SafeStr_10937:int;
      
      private var _panicRoomName:String;
      
      private var _SafeStr_6162:Timer;
      
      public function GuideHelpManager(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _SafeStr_6383 = new HelpController(this);
         _SafeStr_6054 = new GuideSessionController(this);
         _SafeStr_6852 = new ChatReviewReporterFeedbackCtrl(_habboHelp);
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2134(onRoomEnter));
      }
      
      public function get habboHelp() : HabboHelp
      {
         return _habboHelp;
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         if(_habboHelp.newUserTourEnabled && _habboHelp.newIdentity && !_SafeStr_9610 && !_habboHelp.sessionDataManager.isRealNoob)
         {
            _SafeStr_6162 = new Timer(getTourPopupDelay(),1);
            _SafeStr_6162.addEventListener("timer",onTourPopup);
            _SafeStr_6162.start();
            _habboHelp.tracking.trackEventLog("Help","","tour.new_user.create","",getTourPopupDelay());
            _habboHelp.trackGoogle("newbieTourWindow","timer_popupCreated");
         }
      }
      
      private function onTourPopup(param1:TimerEvent) : void
      {
         if(_disposed)
         {
            return;
         }
         _habboHelp.tracking.trackEventLog("Help","","tour.new_user.show","",getTourPopupDelay());
         _habboHelp.trackGoogle("newbieTourWindow","timer_popupShown");
         openTourPopup();
      }
      
      public function openTourPopup() : void
      {
         _SafeStr_6383.openTourPopup();
         _SafeStr_9610 = true;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6383)
         {
            _SafeStr_6383.dispose();
            _SafeStr_6383 = null;
         }
         if(_SafeStr_6054)
         {
            _SafeStr_6054.dispose();
            _SafeStr_6054 = null;
         }
         if(_SafeStr_6852)
         {
            _SafeStr_6852.dispose();
            _SafeStr_6852 = null;
         }
         if(_SafeStr_6162)
         {
            _SafeStr_6162.reset();
            _SafeStr_6162 = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function showGuideTool() : void
      {
         _SafeStr_6054.showGuideTool();
      }
      
      public function showPendingTicket(param1:_SafeCls_2969) : void
      {
         _SafeStr_6383.showPendingTicket(param1);
      }
      
      public function createHelpRequest(param1:uint) : void
      {
         _SafeStr_6054.createHelpRequest(param1);
      }
      
      public function openReportWindow() : void
      {
         _SafeStr_6054.openReportWindow();
      }
      
      public function showFeedback(param1:String) : void
      {
         _SafeStr_6852.show(param1);
      }
      
      private function getTourPopupDelay() : int
      {
         return _habboHelp.getInteger("guide.help.new.user.tour.popup.delay",30) * 1000;
      }
      
      public function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            switch(param1.iconId)
            {
               case "HTIE_ICON_HELP":
                  _habboHelp.toggleNewHelpWindow();
                  break;
               case "HTIE_ICON_GUIDE":
                  showGuideTool();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2969 = "_-NJ"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2970 = "_-d1j"
 * @identifier _SafeStr_6054 = "_-c5"
 * @identifier _SafeStr_6162 = "_-T1j"
 * @identifier _SafeStr_6383 = "_-tD"
 * @identifier _SafeStr_6852 = "_-A2O"
 * @identifier _SafeStr_9610 = "_-LR"
 * @identifier _SafeStr_10937 = "_-u14"
 */
