package com.sulake.habbo.ui.widget.furniture.mysterytrophy
{
   import _SafePkg_2609._SafeCls_3679;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.ui.widget.furniture.contextmenu.FurnitureContextMenuWidget;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class MysteryTrophyOpenDialogView implements _SafeCls_47
   {
      
      private static const _SafeStr_10490:String = "header_button_close";
      
      private static const _SafeStr_10615:String = "cancel";
      
      private static const _SafeStr_10470:String = "ok";
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4549:FurnitureContextMenuWidget;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_7499:int;
      
      public function MysteryTrophyOpenDialogView(param1:FurnitureContextMenuWidget)
      {
         super();
         _SafeStr_4549 = param1;
         _windowManager = param1.windowManager;
         _assets = _SafeStr_4549.assets;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _disposed = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function open(param1:int) : void
      {
         _SafeStr_7499 = param1;
         setWindowContent();
         _window.visible = true;
      }
      
      private function setWindowContent() : void
      {
         var _loc1_:String = null;
         if(!_window)
         {
            _loc1_ = "mysterytrophy_xml";
            _window = _windowManager.buildFromXML(_assets.getAssetByName(_loc1_).content as XML) as _SafeCls_1828;
            addClickListener("ok");
            addClickListener("cancel");
            addClickListener("header_button_close");
            _window.center();
         }
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _window.visible = false;
         }
      }
      
      private function addClickListener(param1:String) : void
      {
         _window.findChildByName(param1).addEventListener("WME_CLICK",onMouseClick);
      }
      
      private function onMouseClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.target.name)
         {
            case "header_button_close":
            case "cancel":
               close();
               break;
            case "ok":
               _loc2_ = getTrophyInscription();
               connection.send(new _SafeCls_3679(_SafeStr_7499,_loc2_));
               close();
         }
      }
      
      private function getTrophyInscription() : String
      {
         var _loc1_:ITextFieldWindow = null;
         if(_window)
         {
            _loc1_ = _window.findChildByName("input") as ITextFieldWindow;
            if(_loc1_)
            {
               return _loc1_.text;
            }
         }
         return null;
      }
      
      private function get connection() : IConnection
      {
         return _SafeStr_4549.handler.container.connection;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3679 = "_-l1m"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_7499 = "_-Q2V"
 * @identifier _SafeStr_10470 = "_-Dk"
 * @identifier _SafeStr_10490 = "_-a1l"
 * @identifier _SafeStr_10615 = "_-H25"
 */
