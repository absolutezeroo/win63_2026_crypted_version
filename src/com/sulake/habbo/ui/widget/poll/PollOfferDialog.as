package com.sulake.habbo.ui.widget.poll
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetPollMessage;
   
   public class PollOfferDialog implements _SafeCls_4235
   {
      
      public static const OK:String = "POLL_OFFER_STATE_OK";
      
      public static const CANCEL:String = "POLL_OFFER_STATE_CANCEL";
      
      public static const UNKNOWN:String = "POLL_OFFER_STATE_UNKNOWN";
      
      private var _disposed:Boolean = false;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_4597:String = "POLL_OFFER_STATE_UNKNOWN";
      
      private var _SafeStr_4549:PollWidget;
      
      private var _SafeStr_4872:int = -1;
      
      public function PollOfferDialog(param1:int, param2:String, param3:String, param4:PollWidget)
      {
         var _loc9_:_SafeCls_1728 = null;
         var _loc5_:_SafeCls_1728 = null;
         var _loc7_:_SafeCls_1728 = null;
         var _loc6_:_SafeCls_1728 = null;
         var _loc8_:IItemListWindow = null;
         var _loc12_:ITextWindow = null;
         var _loc10_:ITextWindow = null;
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4549 = param4;
         var _loc11_:XmlAsset = _SafeStr_4549.assets.getAssetByName("poll_offer") as XmlAsset;
         if(_loc11_ != null)
         {
            _window = _SafeStr_4549.windowManager.buildFromXML(_loc11_.content as XML) as _SafeCls_2110;
            if(_window)
            {
               _window.center();
               _loc9_ = _window.findChildByName("poll_offer_button_ok");
               if(_loc9_ != null)
               {
                  _loc9_.addEventListener("WME_CLICK",onOk);
               }
               _loc5_ = _window.findChildByName("poll_offer_button_cancel");
               if(_loc5_ != null)
               {
                  _loc5_.addEventListener("WME_CLICK",onCancel);
               }
               _loc7_ = _window.findChildByName("poll_offer_button_later");
               if(_loc7_ != null)
               {
                  _loc7_.addEventListener("WME_CLICK",onLater);
               }
               _loc6_ = _window.findChildByName("header_button_close");
               if(_loc6_ != null)
               {
                  _loc6_.addEventListener("WME_CLICK",onClose);
               }
               _loc12_ = _window.findChildByName("poll_offer_headline") as ITextWindow;
               if(_loc12_)
               {
                  _loc12_.htmlText = param2;
                  _loc8_ = _window.findChildByName("poll_offer_headline_wrapper") as IItemListWindow;
                  if(_loc8_)
                  {
                     _window.height += _loc8_.scrollableRegion.height - _loc8_.visibleRegion.height;
                  }
               }
               _loc10_ = _window.findChildByName("poll_offer_summary") as ITextWindow;
               if(_loc10_)
               {
                  _loc10_.htmlText = param3;
                  _loc8_ = _window.findChildByName("poll_offer_summary_wrapper") as IItemListWindow;
                  if(_loc8_)
                  {
                     _window.height += _loc8_.scrollableRegion.height - _loc8_.visibleRegion.height;
                  }
               }
            }
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get state() : String
      {
         return _SafeStr_4597;
      }
      
      public function start() : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4549 = null;
      }
      
      private function onOk(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_4597 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_4597 = "POLL_OFFER_STATE_OK";
         _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetPollMessage("RWPM_START",_SafeStr_4872));
      }
      
      private function onCancel(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_4597 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_4597 = "POLL_OFFER_STATE_CANCEL";
         _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetPollMessage("RWPM_REJECT",_SafeStr_4872));
         _SafeStr_4549.pollCancelled(_SafeStr_4872);
      }
      
      private function onLater(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_4597 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_4597 = "POLL_OFFER_STATE_CANCEL";
         _SafeStr_4549.pollCancelled(_SafeStr_4872);
      }
      
      private function onClose(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_4597 != "POLL_OFFER_STATE_UNKNOWN")
         {
            return;
         }
         _SafeStr_4597 = "POLL_OFFER_STATE_CANCEL";
         _SafeStr_4549.messageListener.processWidgetMessage(new RoomWidgetPollMessage("RWPM_REJECT",_SafeStr_4872));
         _SafeStr_4549.pollCancelled(_SafeStr_4872);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_4235 = "_-41d"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4872 = "_-fR"
 */
