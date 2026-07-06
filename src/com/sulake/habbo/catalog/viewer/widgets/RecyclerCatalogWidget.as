package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.catalog.recycler.FurniSlotItem;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.catalog.recycler.IRecyclerVisualization;
   import com.sulake.habbo.catalog.viewer.CatalogObjectMover;
   import com.sulake.habbo.catalog.viewer.widgets.franksemotions.FrankRecyclerEmotion;
   import com.sulake.habbo.catalog.viewer.widgets.utils.RecyclerEngineAnimator;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.ISelectedRoomObjectData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class RecyclerCatalogWidget extends CatalogWidget implements _SafeCls_2805, IRecyclerVisualization, _SafeCls_1739
   {
      
      private var _SafeStr_4947:CatalogObjectMover;
      
      private var _awaitingImages:Dictionary;
      
      private var _SafeStr_5834:RecyclerEngineAnimator;
      
      private var _SafeStr_5348:Timer;
      
      public function RecyclerCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      private function get recycler() : IRecycler
      {
         return page.viewer.catalog.getRecycler();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_4947 != null)
         {
            _SafeStr_4947.dispose();
            _SafeStr_4947 = null;
         }
         if(recycler != null)
         {
            recycler.cancel();
         }
         if(_SafeStr_5834 != null)
         {
            _SafeStr_5834.dispose();
            _SafeStr_5834 = null;
         }
         if(_SafeStr_5348 != null)
         {
            stopTimer();
         }
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("recyclerWidget");
         renderSlotGraphics();
         renderDucketCost();
         var _loc2_:_SafeCls_1728 = window.findChildByName("recycler_recycle");
         _loc2_.addEventListener("WME_CLICK",onRecycleButtonClick);
         var _loc1_:_SafeCls_1728 = window.findChildByName("abort_region");
         _loc1_.addEventListener("WME_CLICK",onAbortClick);
         patFrankButton.addEventListener("WME_CLICK",onPatFrank);
         abortButtonVisible = false;
         _SafeStr_5834 = new RecyclerEngineAnimator(window.findChildByName("pointer_arrow") as IStaticBitmapWrapperWindow,window.parent.findChildByName("recycle_machine") as IStaticBitmapWrapperWindow,onAnimationComplete);
         if(recycler == null)
         {
            return false;
         }
         recycler.init(this);
         return true;
      }
      
      private function onPatFrank(param1:WindowMouseEvent) : void
      {
         var _loc2_:FrankRecyclerEmotion = new FrankRecyclerEmotion(emoji2BitmapTemplate);
         _loc2_.start(disabledBorder);
      }
      
      public function updateUI() : void
      {
         var _loc1_:_SafeCls_1728 = window;
         while(_loc1_ != null)
         {
            _loc1_.procedure = onMainContainerEvent;
            _loc1_.mouseThreshold = 0;
            _loc1_ = _loc1_.parent;
         }
         var _loc2_:_SafeCls_1728 = (window.parent as _SafeCls_1828).findChildByName("catalog.header.description");
         if(_loc2_ != null)
         {
            _loc2_.caption = "${recycler.info.ready}";
         }
         disabledBorder.visible = recycler.recyclerDisabled;
         updateRecycleButton();
      }
      
      private function startTimer() : void
      {
         _SafeStr_5348 = new Timer(1000);
         _SafeStr_5348.addEventListener("timer",onTimerTick);
         _SafeStr_5348.start();
      }
      
      private function stopTimer() : void
      {
         if(_SafeStr_5348)
         {
            _SafeStr_5348.stop();
            _SafeStr_5348.removeEventListener("timer",onTimerTick);
            _SafeStr_5348 = null;
         }
      }
      
      private function onTimerTick(param1:TimerEvent) : void
      {
         updateRecycleButton();
         if(recycler.secondsToWait() <= 0)
         {
            stopTimer();
         }
      }
      
      private function renderSlotGraphics() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_2133 = null;
         var _loc2_:BitmapData = getAssetBitmapData("ctlg_recycler_slot_bg");
         if(_loc2_ == null)
         {
            return;
         }
         _loc3_ = 1;
         while(_loc3_ <= recycler.numberOfSlots)
         {
            _loc1_ = window.findChildByName("slot_bg_" + _loc3_) as _SafeCls_2133;
            if(_loc1_ != null)
            {
               _loc1_.bitmap = _loc2_.clone();
               _loc1_.procedure = onSlotMouseEvent;
               _loc1_.mouseThreshold = 0;
            }
            _loc3_++;
         }
         _loc3_ = 1;
         while(_loc3_ <= recycler.numberOfSlots)
         {
            _loc1_ = window.findChildByName("slot_img_" + _loc3_) as _SafeCls_2133;
            if(_loc1_ != null)
            {
               _loc1_.bitmap = _loc2_.clone();
               _loc1_.procedure = onSlotMouseEvent;
               _loc1_.mouseThreshold = 0;
            }
            _loc3_++;
         }
      }
      
      private function renderDucketCost() : void
      {
         if(window == null || recycler == null)
         {
            return;
         }
         var _loc1_:ITextWindow = window.findChildByName("ducket_cost") as ITextWindow;
         var _loc3_:IIconWindow = window.findChildByName("ducket_icon") as IIconWindow;
         var _loc2_:int = recycler.ducketCost;
         if(_loc2_ == 0)
         {
            _loc1_.visible = false;
            _loc3_.visible = false;
         }
         else
         {
            _loc1_.visible = true;
            _loc3_.visible = true;
            _loc1_.text = String(_loc2_);
         }
      }
      
      public function updateSlots() : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2133 = null;
         var _loc2_:FurniSlotItem = null;
         var _loc1_:_SafeCls_2163 = null;
         if(window == null || recycler == null)
         {
            return;
         }
         _awaitingImages = new Dictionary();
         _loc4_ = 0;
         while(_loc4_ < recycler.numberOfSlots)
         {
            _loc3_ = window.findChildByName("slot_img_" + (_loc4_ + 1)) as _SafeCls_2133;
            if(_loc3_ == null)
            {
               return;
            }
            _loc2_ = recycler.getSlotContent(_loc4_);
            if(_loc2_ == null)
            {
               _loc3_.bitmap = new BitmapData(1,1,true,16777215);
            }
            else
            {
               _loc1_ = getFurniImageResult(_loc2_);
               if(_loc1_ != null)
               {
                  if(_loc1_.data != null)
                  {
                     updateImage(_loc1_.data,_loc3_);
                  }
                  else
                  {
                     _awaitingImages[_loc1_.id] = _loc4_;
                  }
               }
            }
            _loc4_++;
         }
      }
      
      private function updateImage(param1:BitmapData, param2:_SafeCls_2133) : void
      {
         var _loc4_:BitmapData = new BitmapData(param2.width,param2.height,true,16777215);
         _loc4_.fillRect(_loc4_.rect,16777215);
         var _loc3_:Point = new Point((param2.width - param1.width) / 2,(param2.height - param1.height) / 2);
         _loc4_.copyPixels(param1,param1.rect,_loc3_,null,null,true);
         param2.bitmap = _loc4_;
         param1.dispose();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_2133 = null;
         if(_awaitingImages != null && param1 in _awaitingImages)
         {
            _loc4_ = int(_awaitingImages[param1]);
            delete _awaitingImages[param1];
            _loc3_ = window.findChildByName("slot_img_" + (_loc4_ + 1)) as _SafeCls_2133;
            if(_loc3_ == null)
            {
               return;
            }
            updateImage(param2,_loc3_);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
         if(_awaitingImages != null)
         {
            delete _awaitingImages[param1];
         }
      }
      
      private function getFurniImageResult(param1:FurniSlotItem) : _SafeCls_2163
      {
         if(param1 == null || page.viewer.roomEngine == null)
         {
            return null;
         }
         if(param1.category == 10)
         {
            return page.viewer.roomEngine.getFurnitureIcon(param1.typeId,this);
         }
         if(param1.category == 20)
         {
            return page.viewer.roomEngine.getWallItemIcon(param1.typeId,this,param1.xxxExtra);
         }
         return null;
      }
      
      private function get easterEggMode() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:FurniSlotItem = null;
         if(recycler == null)
         {
            return false;
         }
         _awaitingImages = new Dictionary();
         _loc2_ = 0;
         while(_loc2_ < recycler.numberOfSlots)
         {
            _loc1_ = recycler.getSlotContent(_loc2_);
            if(page.viewer.roomEngine.getFurnitureType(_loc1_.typeId) == "wf_act_reset_timers")
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function onMainContainerEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(page == null || page.viewer == null)
         {
            return;
         }
         var _loc5_:IRoomEngine = page.viewer.roomEngine;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:ISelectedRoomObjectData = _loc5_.getSelectedObjectData(_loc5_.activeRoomId);
         switch(param1.type)
         {
            case "WME_OUT":
               if(_SafeStr_4947 != null)
               {
                  _SafeStr_4947.onMainContainerEvent(param1,param2,_loc4_);
               }
               break;
            case "WME_MOVE":
               if(_SafeStr_4947 != null)
               {
                  _SafeStr_4947.onMainContainerEvent(param1,param2,_loc4_);
               }
               break;
            case "WME_OVER":
               if(_SafeStr_4947 == null)
               {
                  _SafeStr_4947 = new CatalogObjectMover();
                  _SafeStr_4947.mainContainer = window;
                  _SafeStr_4947.roomEngine = _loc5_;
               }
         }
         var _loc3_:Boolean = _SafeStr_4947 != null && _SafeStr_4947.state;
         if(_loc3_ && _loc5_.getObjectMoverIconSpriteVisible())
         {
            _loc5_.setObjectMoverIconSpriteVisible(false);
         }
      }
      
      private function onSlotMouseEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var objectData:ISelectedRoomObjectData;
         var slotId:int;
         var event:_SafeCls_1884 = param1;
         var target:_SafeCls_1728 = param2;
         var roomEngine:IRoomEngine = page.viewer.roomEngine;
         if(roomEngine == null || recycler == null)
         {
            return;
         }
         objectData = roomEngine.getSelectedObjectData(roomEngine.activeRoomId);
         if(event.type == "WME_UP")
         {
            if(event.window.name.indexOf("slot_") == 0)
            {
               slotId = int(event.window.name.charAt(event.window.name.length - 1)) - 1;
               if(objectData != null)
               {
                  if(objectData.operation != "OBJECT_PLACE")
                  {
                     page.viewer.catalog.windowManager.alert("${generic.alert.title}","${catalog.alert.recycler.inventory}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
                     {
                        param1.dispose();
                     });
                     return;
                  }
                  recycler.placeObjectAtSlot(slotId,objectData.id,objectData.category,objectData.typeId,objectData.instanceData);
               }
               else
               {
                  recycler.releaseSlot(slotId);
               }
               roomEngine.cancelRoomObjectInsert();
               if(_SafeStr_4947 != null)
               {
                  _SafeStr_4947.resetIcon();
               }
               return;
            }
         }
         if(event.type == "WME_MOVE")
         {
            onMainContainerEvent(event,target);
         }
      }
      
      public function updateRecycleButton() : void
      {
         var _loc2_:int = 0;
         if(disposed || window == null)
         {
            return;
         }
         var _loc1_:_SafeCls_1728 = window.findChildByName("recycler_recycle");
         if(_loc1_ != null)
         {
            _loc2_ = recycler.secondsToWait();
            if(_loc2_ > 0)
            {
               _loc1_.caption = page.viewer.catalog.localization.getLocalizationWithParams("catalog.recycler.button.wait","","s",_loc2_);
            }
            else
            {
               _loc1_.caption = "${catalog.recycler.button.recycle}";
            }
            if(recycler.isReadyToRecycle() && !_SafeStr_5834.isBusy() && _loc2_ <= 0)
            {
               _loc1_.enable();
            }
            else
            {
               _loc1_.disable();
            }
            if(_SafeStr_5348 == null && recycler.secondsToWait() > 0)
            {
               startTimer();
            }
         }
      }
      
      private function onRecycleButtonClick(param1:WindowMouseEvent) : void
      {
         var event:WindowMouseEvent = param1;
         if(!recycler.hasEnoughDuckets())
         {
            page.viewer.catalog.windowManager.alert("${generic.alert.title}","${catalog.alert.notenough.activitypoints.title.0}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               param1.dispose();
            });
            return;
         }
         _SafeStr_5834.start(easterEggMode);
         updateRecycleButton();
         abortButtonVisible = true;
      }
      
      private function onAbortClick(param1:WindowMouseEvent) : void
      {
         abortButtonVisible = false;
         _SafeStr_5834.stop();
         updateRecycleButton();
         setTimeout(resetAnimation,650);
      }
      
      private function onAnimationComplete() : void
      {
         if(recycler != null)
         {
            recycler.executeRecycler();
            recycler.setNextRecycleAllowedTimestamp(getTimer() + recycler.timeout * 1000);
         }
         updateRecycleButton();
         setTimeout(resetAnimation,1000);
         abortButtonVisible = false;
      }
      
      private function resetAnimation() : void
      {
         _SafeStr_5834.reset();
      }
      
      private function set abortButtonVisible(param1:Boolean) : void
      {
         var _loc2_:_SafeCls_1728 = window.findChildByName("abort_region");
         _loc2_.visible = param1;
      }
      
      private function get disabledBorder() : _SafeCls_2254
      {
         return window.findChildByName("disabled_border") as _SafeCls_2254;
      }
      
      private function get patFrankButton() : _SafeCls_2013
      {
         return window.findChildByName("pat_frank_btn") as _SafeCls_2013;
      }
      
      private function get emoji1Bitmap() : IStaticBitmapWrapperWindow
      {
         return window.findChildByName("emoji_1") as IStaticBitmapWrapperWindow;
      }
      
      private function get emoji2BitmapTemplate() : IStaticBitmapWrapperWindow
      {
         return window.findChildByName("emoji_2_template") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_4947 = "_-o1B"
 * @identifier _SafeStr_5348 = "_-31q"
 * @identifier _SafeStr_5834 = "_-cQ"
 */
