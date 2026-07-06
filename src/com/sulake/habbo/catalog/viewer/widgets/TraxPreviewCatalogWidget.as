package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.sound.ISongInfo;
   import com.sulake.habbo.sound._SafeCls_95;
   
   public class TraxPreviewCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _soundManager:_SafeCls_95;
      
      private var _SafeStr_5643:_SafeCls_2013;
      
      private var _SafeStr_5576:int = -1;
      
      public function TraxPreviewCatalogWidget(param1:_SafeCls_1828, param2:_SafeCls_95)
      {
         super(param1);
         _SafeStr_5643 = _window.findChildByName("listen") as _SafeCls_2013;
         _SafeCls_51.log("Trax listener found button: " + _SafeStr_5643);
         if(_SafeStr_5643 != null)
         {
            _SafeStr_5643.addEventListener("WME_CLICK",onClickPlay);
            _SafeStr_5643.disable();
         }
         _soundManager = param2;
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5643 != null)
         {
            _SafeStr_5643.removeEventListener("WME_CLICK",onClickPlay);
         }
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
            _soundManager = null;
         }
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(page.offers.length == 0)
         {
            return false;
         }
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         return true;
      }
      
      override public function closed() : void
      {
         super.closed();
         if(_soundManager != null && _soundManager.musicController != null)
         {
            _soundManager.musicController.stop(3);
         }
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null || param1.offer == null)
         {
            return;
         }
         var _loc3_:Boolean = false;
         var _loc2_:_SafeCls_1970 = param1.offer.product;
         if(_loc2_.extraParam.length > 0)
         {
            _SafeStr_5576 = parseInt(_loc2_.extraParam);
            _loc3_ = true;
         }
         if(_SafeStr_5643 != null)
         {
            if(_loc3_)
            {
               _SafeStr_5643.enable();
            }
            else
            {
               _SafeStr_5643.disable();
            }
         }
      }
      
      private function onClickPlay(param1:WindowMouseEvent) : void
      {
         if(_soundManager != null && _soundManager.musicController != null)
         {
            forceNoFadeoutOnPlayingSong(0);
            forceNoFadeoutOnPlayingSong(3);
            _soundManager.musicController.playSong(_SafeStr_5576,3,15,40,0,2);
         }
      }
      
      private function forceNoFadeoutOnPlayingSong(param1:int) : void
      {
         var _loc2_:ISongInfo = null;
         var _loc3_:int = _soundManager.musicController.getSongIdPlayingAtPriority(param1);
         if(_loc3_ != -1)
         {
            _loc2_ = _soundManager.musicController.getSongInfo(_loc3_);
            if(_loc2_.soundObject != null)
            {
               _loc2_.soundObject.fadeOutSeconds = 0;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_5576 = "_-G1m"
 * @identifier _SafeStr_5643 = "_-Vw"
 */
