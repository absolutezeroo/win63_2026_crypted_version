package com.sulake.habbo.ui.widget.camera
{
   import _SafePkg_3032._SafeCls_3233;
   import _SafePkg_3032._SafeCls_3602;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication.messages.outgoing.camera._SafeCls_2050;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.quest._SafeCls_75;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.IRoomWidgetHandlerContainer;
   import com.sulake.habbo.ui.RoomDesktop;
   import com.sulake.habbo.ui.RoomUI;
   import com.sulake.habbo.ui.handler.CameraWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class CameraWidget extends RoomWidgetBase
   {
      
      private var _SafeStr_4617:RoomUI;
      
      private var _SafeStr_5408:CameraViewFinder;
      
      private var _SafeStr_4687:CameraPhotoLab;
      
      public var url:String;
      
      public function CameraWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_49, param5:_SafeCls_85, param6:RoomUI)
      {
         super(param1,param2,param3,param5);
         _SafeStr_4617 = param6;
         this.handler.widget = this;
         _SafeStr_5408 = new CameraViewFinder(this);
         if(roomEngine)
         {
            roomEngine.events.addEventListener("REE_DISPOSED",onRoomDisposed);
            roomEngine.events.addEventListener("REE_ROOM_ZOOMED",onRoomZoomed);
         }
         this.handler.sendInitCameraMessage();
         var _loc7_:_SafeCls_75 = this.handler.roomDesktop.questEngine;
         if(_loc7_ != null)
         {
            _loc7_.ensureAchievementsInitialized();
         }
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _SafeStr_4617.catalog;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_5408)
         {
            _SafeStr_5408.dispose();
            _SafeStr_5408 = null;
         }
         if(_SafeStr_4687)
         {
            _SafeStr_4687.dispose();
            _SafeStr_4687 = null;
         }
         super.dispose();
      }
      
      public function get container() : IRoomWidgetHandlerContainer
      {
         return handler ? handler.container : null;
      }
      
      public function get handler() : CameraWidgetHandler
      {
         return _SafeStr_4574 as CameraWidgetHandler;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return container ? container.roomEngine : null;
      }
      
      public function startTakingPhoto(param1:String) : void
      {
         if(roomEngine && roomEngine.getRoomCanvasScale() != 1)
         {
            windowManager.alert(_SafeStr_4683.getLocalization("camera.zoom.missing.header"),_SafeStr_4683.getLocalization("camera.zoom.missing.body"),0,null);
            return;
         }
         if(component.getProperty("camera.effects.enabled") == "true")
         {
            CameraPhotoLab.preloadEffects(_SafeStr_4617.context.configuration.getProperty("image.library.url"),_SafeStr_4617.getProperty("camera.available.effects"),_SafeStr_4683);
         }
         if(_SafeStr_4687)
         {
            _SafeStr_4687.dispose();
         }
         _SafeStr_5408.toggleVisible(param1);
      }
      
      public function get component() : RoomUI
      {
         return _SafeStr_4617;
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_1728
      {
         var _loc5_:_SafeCls_1742 = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_1728 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1 + "_xml");
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc5_ + ", " + windowManager + "!");
            throw e;
         }
         return _loc4_;
      }
      
      private function onRoomDisposed(param1:RoomEngineEvent) : void
      {
         hide();
      }
      
      private function onRoomZoomed(param1:RoomEngineEvent) : void
      {
         if(roomEngine && roomEngine.getRoomCanvasScale() != 1)
         {
            hide();
         }
      }
      
      private function hide() : void
      {
         if(_SafeStr_5408)
         {
            _SafeStr_5408.hide();
         }
         if(_SafeStr_4687)
         {
            _SafeStr_4687.dispose();
         }
      }
      
      public function snapShotRoomCanvas(param1:BitmapData, param2:Matrix, param3:Boolean) : Boolean
      {
         var _loc4_:IRoomSession = container.roomSession;
         return roomEngine.snapshotRoomCanvasToBitmap(_loc4_.roomId,container.getFirstCanvasId(),param1,param2,param3);
      }
      
      public function triggetCameraShutterSound() : void
      {
         container.soundManager.playSound("CAMERA_shutter");
      }
      
      public function editPhoto(param1:BitmapData) : void
      {
         _SafeStr_4687 = new CameraPhotoLab(this);
         _SafeStr_4687.openPhotoLab(param1);
      }
      
      public function changeCaptionFieldText(param1:String, param2:Boolean = false) : void
      {
         if(_SafeStr_4687)
         {
            _SafeStr_4687.setCaptionText(param1);
            if(param2)
            {
               _SafeStr_4687.show();
               _SafeStr_4687.closePurchaseConfirmation();
            }
         }
      }
      
      public function getViewPort() : Rectangle
      {
         if(_SafeStr_5408)
         {
            return _SafeStr_5408.getViewPort();
         }
         return new Rectangle(0,0,0,0);
      }
      
      public function purchaseSuccessful() : void
      {
         if(_SafeStr_4687)
         {
            _SafeStr_4687.animateSuccessfulPurchase();
         }
      }
      
      public function setRenderedPhotoUrl(param1:String) : void
      {
         if(_SafeStr_4687)
         {
            _SafeStr_4687.setRenderedPhotoUrl(param1);
         }
      }
      
      public function publishingStatus(param1:_SafeCls_3233) : void
      {
         if(_SafeStr_4687)
         {
            _SafeStr_4687.publishingStatus(param1);
         }
      }
      
      public function competitionStatus(param1:_SafeCls_3602) : void
      {
         if(_SafeStr_4687)
         {
            _SafeStr_4687.competitionStatus(param1);
         }
      }
      
      public function sendPhotoData() : Boolean
      {
         var _loc1_:_SafeCls_2050 = _SafeStr_5408.getRenderRoomMessage();
         if(_SafeStr_4687)
         {
            _loc1_.addEffectData(_SafeStr_4687.getEffectDataJson());
            _loc1_.setZoom(_SafeStr_4687.getZoom());
         }
         _loc1_.compressData();
         if(_loc1_.isSendable())
         {
            handler.sendPhotoData(_loc1_);
            return true;
         }
         return false;
      }
      
      override public function release() : void
      {
         super.release();
         (_SafeStr_4574 as CameraWidgetHandler).roomDesktop = null;
      }
      
      override public function reuse(param1:IRoomDesktop) : void
      {
         super.reuse(param1);
         (_SafeStr_4574 as CameraWidgetHandler).roomDesktop = param1 as RoomDesktop;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_75 = "_-MC"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_2050 = "_-O2I"
 * @identifier _SafeCls_3233 = "_-8D"
 * @identifier _SafeCls_3602 = "_-U2L"
 * @identifier _SafePkg_3032 = "_-A1R"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4683 = "_-61a"
 * @identifier _SafeStr_4687 = "_-hk"
 * @identifier _SafeStr_5408 = "_-Hb"
 */
