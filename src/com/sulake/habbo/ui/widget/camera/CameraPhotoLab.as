package com.sulake.habbo.ui.widget.camera
{
   import _SafePkg_3032._SafeCls_3233;
   import _SafePkg_3032._SafeCls_3602;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.utils.images._SafeCls_1988;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.quest._SafeCls_75;
   import com.sulake.habbo.tracking.HabboTracking;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.globalization.DateTimeFormatter;
   import flash.net.FileReference;
   import flash.utils.ByteArray;
   import flash.utils.setTimeout;
   
   public class CameraPhotoLab implements _SafeCls_47
   {
      
      private static var TEXT_WIDTH_MARGIN:int = 6;
      
      private static var _SafeStr_4808:PhotoPurchaseConfirmationDialog;
      
      private var _SafeStr_4549:CameraWidget;
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4794:_SafeCls_2133;
      
      private var _SafeStr_7384:BitmapData;
      
      private var _SafeStr_5289:CameraFxStrengthSlider;
      
      private var _sliderEffectInfo:ITextWindow;
      
      private var _SafeStr_4917:CameraEffect;
      
      private var _SafeStr_5006:_SafeCls_481 = new _SafeCls_481();
      
      private var _itemGrid:IScrollableGridWindow;
      
      private var _SafeStr_7193:Sprite;
      
      private var _SafeStr_6837:_SafeCls_481 = new _SafeCls_481();
      
      private var _captionInputKeyEvents:int = 0;
      
      private var _SafeStr_9339:String = "";
      
      private var _SafeStr_8068:Boolean = false;
      
      private var _SafeStr_5439:FileReference = new FileReference();
      
      public function CameraPhotoLab(param1:CameraWidget)
      {
         super();
         _SafeStr_4549 = param1;
      }
      
      public static function preloadEffects(param1:String, param2:String, param3:_SafeCls_85) : void
      {
         var _loc5_:Array = [];
         var _loc4_:_SafeCls_481 = CameraEffect.getEffects(param2,param3);
         for each(var _loc6_ in _loc4_)
         {
            if(_loc6_.type == "composite" || _loc6_.type == "frame")
            {
               _loc5_.push(_loc6_.name);
            }
         }
         CameraFxPreloader.init(param1,_loc5_);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4808)
         {
            _SafeStr_4808.hide();
         }
         CameraEffect.resetAllEffects();
         _SafeStr_7384 = null;
         _SafeStr_4549 = null;
         _SafeStr_4794 = null;
         if(_SafeStr_5289 != null)
         {
            _SafeStr_5289.dispose();
            _SafeStr_5289 = null;
         }
         _sliderEffectInfo = null;
         _SafeStr_4917 = null;
         _SafeStr_5006 = null;
         _SafeStr_6837 = null;
         _disposed = true;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function setImageAndFilterButtons(param1:BitmapData) : void
      {
         _SafeStr_7384 = param1.clone();
         _SafeStr_4794.bitmap = param1;
         buildFilterButtons();
      }
      
      internal function setSelectedFxValue(param1:Number) : void
      {
         if(_SafeStr_4917)
         {
            _SafeStr_4917.value = param1;
            updateSliderEffectInfo();
            renderAllEffects();
         }
      }
      
      private function updateSliderEffectInfo() : void
      {
         _sliderEffectInfo.text = _SafeStr_4917.description + " " + int(_SafeStr_4917.getEffectStrength() * 100) + "%";
         _sliderEffectInfo.width = _sliderEffectInfo.textWidth + TEXT_WIDTH_MARGIN;
      }
      
      internal function setCaptionText(param1:String) : void
      {
         ITextWindow(_window.findChildByName("captionInput")).text = param1;
      }
      
      private function buildTypeButtons() : void
      {
         var _loc5_:int = 0;
         _loc5_ = 6;
         var _loc3_:int = 0;
         _loc3_ = 2;
         if(_SafeStr_6837.length > 0)
         {
            return;
         }
         var _loc1_:int = (_window as _SafeCls_2110).margins.left + _itemGrid.x;
         var _loc2_:_SafeCls_1828 = createTypeButton("colormatrix","camera_icon_colorfilter");
         _loc2_.x = _loc1_ + (_itemGrid.width - (2 * (_loc2_.width + 6) - 6)) / 2;
         _loc2_.y = 50;
         _window.addChild(_loc2_);
         var _loc4_:_SafeCls_1828 = createTypeButton("composite","camera_icon_compositefilter");
         _loc4_.x = _loc2_.right + 6;
         _loc4_.y = _loc2_.y;
         _window.addChild(_loc4_);
      }
      
      private function buildFilterButtons() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         var _loc5_:String = null;
         if(CameraFxPreloader.preloadFinished() == false)
         {
            setTimeout(buildFilterButtons,200);
         }
         var _loc6_:int = 0;
         var _loc7_:_SafeCls_75 = _SafeStr_4549.handler.roomDesktop.questEngine;
         if(_loc7_ != null)
         {
            _loc6_ = _loc7_.getAchievementLevel("explore","ACH_CameraPhotoCount");
            if(_loc6_ == 0)
            {
               _loc6_ = _loc7_.getAchievementLevel("archive","ACH_CameraPhotoCount");
            }
         }
         var _loc2_:_SafeCls_481 = CameraEffect.getEffects(_SafeStr_4549.component.getProperty("camera.available.effects"),_SafeStr_4549.localizations);
         for each(var _loc4_ in _loc2_)
         {
            _loc1_ = createFxButton(_loc4_,_SafeStr_7384.clone(),_loc6_);
            if(_loc1_)
            {
               _loc5_ = _loc4_.description;
               if(_loc6_ < _loc4_.achievementLevel)
               {
                  _loc5_ = _SafeStr_4549.localizations.getLocalization("camera.effect.required.level") + " " + _loc4_.achievementLevel;
               }
               IRegionWindow(_loc1_).toolTipCaption = _loc5_;
            }
         }
         var _loc3_:_SafeCls_1828 = _window.findChildByName("slider_container") as _SafeCls_1828;
         _SafeStr_5289 = new CameraFxStrengthSlider(this,_loc3_,_SafeStr_4549.windowManager.assets);
         _SafeStr_5289.disable();
         CameraEffect.setMaxValue(_SafeStr_5289.getScale());
         setFilterType("colormatrix");
      }
      
      private function createTypeButton(param1:String, param2:String) : _SafeCls_1828
      {
         var _loc3_:IRegionWindow = _SafeStr_4549.getXmlWindow("camera_typebutton") as IRegionWindow;
         var _loc4_:_SafeCls_2133 = _loc3_.findChildByName("icon") as _SafeCls_2133;
         _loc4_.bitmap = (_SafeStr_4549.windowManager.assets.getAssetByName(param2).content as BitmapData).clone();
         _loc3_.name = "typebutton," + param1;
         _loc3_.toolTipCaption = param1;
         _SafeStr_6837.add(param1,_loc3_);
         return _loc3_;
      }
      
      private function createFxButton(param1:CameraEffect, param2:BitmapData, param3:int) : _SafeCls_1828
      {
         var _loc7_:_SafeCls_2133 = null;
         var _loc5_:Number = NaN;
         var _loc8_:Matrix = null;
         var _loc9_:Bitmap = null;
         var _loc6_:_SafeCls_1728 = null;
         var _loc4_:_SafeCls_1828 = _SafeStr_4549.getXmlWindow("camera_filterbutton") as _SafeCls_1828;
         if(param3 >= param1.achievementLevel)
         {
            _loc7_ = _loc4_.findChildByName("content") as _SafeCls_2133;
            _loc7_.bitmap = new BitmapData(_loc7_.width,_loc7_.height,true,0);
            _loc5_ = _loc7_.width / param2.width;
            _loc8_ = new Matrix();
            _loc8_.scale(_loc5_,_loc5_);
            _loc9_ = new Bitmap(param2,"auto",true);
            switch(param1.type)
            {
               case "colormatrix":
                  param2.applyFilter(param2,param2.rect,new Point(0,0),param1.getColorMatrixFilter(true));
                  break;
               case "composite":
                  if(CameraFxPreloader.getImage(param1.name) == null)
                  {
                     return null;
                  }
                  param2.draw(CameraFxPreloader.getImage(param1.name),null,null,param1.blendmode,null,true);
                  break;
               case "frame":
                  if(CameraFxPreloader.getImage(param1.name) == null)
                  {
                     return null;
                  }
                  param2.draw(CameraFxPreloader.getImage(param1.name),null,null,null,null,true);
            }
            _loc7_.bitmap.draw(_loc9_,_loc8_,null,null,null,true);
            _loc4_.procedure = effectButtonClick;
         }
         else
         {
            _loc6_ = _loc4_.findChildByName("lock_indicator") as _SafeCls_1728;
            _loc6_.visible = true;
         }
         _loc4_.name = param1.name;
         param1.button = _loc4_;
         _SafeStr_5006[_loc4_.name] = param1;
         return _loc4_;
      }
      
      public function openPhotoLab(param1:BitmapData) : void
      {
         _window = _SafeStr_4549.getXmlWindow("camera_editor") as _SafeCls_1828;
         _window.center();
         if(_SafeStr_4549.component.getProperty("camera.effects.enabled") != "true")
         {
            openPurchaseConfirmationDialog(null);
            return;
         }
         _itemGrid = _window.findChildByName("item_grid") as IScrollableGridWindow;
         _itemGrid.spacing = 7;
         _SafeStr_4794 = _window.findChildByName("image") as _SafeCls_2133;
         _window.procedure = windowEventHandler;
         var _loc10_:ITextWindow = ITextWindow(_window.findChildByName("captionInput"));
         _loc10_.procedure = captionProcedure;
         var _loc6_:_SafeCls_1729 = _window.findChildByName("purchase_display_object") as _SafeCls_1729;
         _SafeStr_7193 = new Sprite();
         _SafeStr_7193.graphics.beginFill(16711680,0);
         _SafeStr_7193.graphics.drawRect(0,0,_loc6_.width,_loc6_.height);
         _loc6_.setDisplayObject(_SafeStr_7193);
         _SafeStr_7193.addEventListener("click",openPurchaseConfirmationDialog);
         var _loc7_:IRegionWindow = _window.findChildByName("zoom_button") as IRegionWindow;
         var _loc11_:_SafeCls_2254 = _loc7_.getChildByName("centerizer") as _SafeCls_2254;
         var _loc5_:ITextWindow = _loc11_.getChildByName("zoom_text") as ITextWindow;
         _loc5_.width = _loc5_.textWidth + TEXT_WIDTH_MARGIN;
         var _loc8_:IRegionWindow = _window.findChildByName("save_button") as IRegionWindow;
         var _loc4_:_SafeCls_2254 = _loc8_.getChildByName("centerizer") as _SafeCls_2254;
         var _loc9_:ITextWindow = _loc4_.getChildByName("save_text") as ITextWindow;
         _loc9_.width = _loc9_.textWidth + TEXT_WIDTH_MARGIN;
         var _loc2_:_SafeCls_1729 = _window.findChildByName("save_click_catcher") as _SafeCls_1729;
         var _loc3_:Sprite = new Sprite();
         _loc3_.graphics.beginFill(16711680,0);
         _loc3_.graphics.drawRect(0,0,_loc2_.width,_loc2_.height);
         _loc2_.setDisplayObject(_loc3_);
         _loc3_.addEventListener("click",offerSaveAsFile);
         buildTypeButtons();
         setImageAndFilterButtons(param1);
         _sliderEffectInfo = _window.findChildByName("slider_effect_info") as ITextWindow;
         CameraEffect.resetAllEffects();
      }
      
      private function effectButtonClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:CameraEffect = null;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param2.name == "remove_effect_button")
         {
            if(_SafeStr_5006.hasKey(param2.parent.name))
            {
               _loc3_ = _SafeStr_5006[param2.parent.name];
               _loc3_.setChosen(false);
               if(_SafeStr_4917 == _loc3_)
               {
                  _SafeStr_5289.disable();
                  _SafeStr_4917 = null;
               }
               renderAllEffects();
               return;
            }
         }
         if(_SafeStr_5006.hasKey(param2.name))
         {
            setActiveEffect(_SafeStr_5006[param2.name]);
         }
      }
      
      private function captionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WKE_KEY_DOWN")
         {
            if(WindowKeyboardEvent(param1).ctrlKey || WindowKeyboardEvent(param1).charCode == 0)
            {
               _captionInputKeyEvents = 0;
            }
            else
            {
               _captionInputKeyEvents = _captionInputKeyEvents + 1;
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _captionInputKeyEvents = 0;
         }
         else if(param1.type == "WE_CHANGE")
         {
            if(_captionInputKeyEvents == 1)
            {
               _SafeStr_9339 = ITextWindow(_window.findChildByName("captionInput")).text;
            }
            else
            {
               setCaptionText(_SafeStr_9339);
            }
            _captionInputKeyEvents = 0;
         }
      }
      
      private function openPurchaseConfirmationDialog(param1:MouseEvent) : void
      {
         if(_SafeStr_4808)
         {
            _SafeStr_4808.hide();
         }
         if(_SafeStr_4549.container.sessionDataManager.isAccountSafetyLocked())
         {
            _SafeStr_4549.windowManager.alert("${generic.alert.title}","${notifications.text.safety_locked}",0,null);
            if(_SafeStr_4549.component.getProperty("camera.effects.enabled") != "true")
            {
               dispose();
            }
            return;
         }
         _SafeStr_4808 = new PhotoPurchaseConfirmationDialog(_SafeStr_4549,ITextWindow(_window.findChildByName("captionInput")).text);
         var _loc2_:Boolean = _SafeStr_4549.sendPhotoData();
         _SafeStr_4808.setPrices(_SafeStr_4549.handler.creditPrice,_SafeStr_4549.handler.ducketPrice,_SafeStr_4549.handler.publishDucketPrice);
         HabboTracking.getInstance().trackEventLog("Stories","camera","stories.photo.purchase_dialog_opened");
         if(!_loc2_)
         {
            _SafeStr_4808.setRenderingFailed();
            _SafeStr_4549.windowManager.alert("${generic.alert.title}","${camera.alert.too_much_stuff}",0,null);
         }
         hide();
      }
      
      public function hide() : void
      {
         _window.visible = false;
      }
      
      public function show() : void
      {
         _window.visible = true;
      }
      
      public function closePurchaseConfirmation() : void
      {
         if(_SafeStr_4808)
         {
            _SafeStr_4808.hide();
            _SafeStr_4808 = null;
         }
      }
      
      internal function animateSuccessfulPurchase() : void
      {
         if(_SafeStr_4808)
         {
            _SafeStr_4808.animateIconToToolbar();
         }
      }
      
      public function publishingStatus(param1:_SafeCls_3233) : void
      {
         if(_SafeStr_4808)
         {
            _SafeStr_4808.publishingStatus(param1);
         }
      }
      
      public function competitionStatus(param1:_SafeCls_3602) : void
      {
         if(_SafeStr_4808)
         {
            _SafeStr_4808.competitionStatus(param1);
         }
      }
      
      private function offerSaveAsFile(param1:MouseEvent) : void
      {
         var _loc2_:DateTimeFormatter = null;
         var _loc4_:String = null;
         var _loc3_:BitmapData = _SafeStr_4794.bitmap.clone();
         var _loc5_:ByteArray = _SafeCls_1988.encode(_loc3_);
         try
         {
            _loc2_ = new DateTimeFormatter("i-default");
            _loc2_.setDateTimePattern("yyyy-MM-dd_HH-mm-ss");
            _loc4_ = "Habbo_" + _loc2_.format(new Date()) + ".png";
            _SafeStr_5439.save(_loc5_,_loc4_);
         }
         catch(error:Error)
         {
         }
      }
      
      public function logChosenEffects() : void
      {
         for each(var _loc1_ in _SafeStr_5006)
         {
            if(_loc1_.isOn)
            {
               HabboTracking.getInstance().trackEventLog("Stories","camera","stories.photo.effect.chosen",_loc1_.name);
            }
         }
      }
      
      private function windowEventHandler(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(_disposed || !_window || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "cancel_button":
               _SafeStr_4549.startTakingPhoto("effectEditorCancel");
               dispose();
               break;
            case "header_button_close":
               dispose();
               break;
            case "help_button":
               _SafeStr_4549.component.context.createLinkEvent("habbopages/camera");
               break;
            default:
               _SafeStr_5289.disable();
               if(_SafeStr_4917 != null)
               {
                  _SafeStr_4917.turnOffHighlight();
               }
               break;
            case "zoom_button":
               _SafeStr_8068 = !_SafeStr_8068;
               renderAllEffects();
               break;
            case "save_button":
            case "slider_container":
         }
         if(param2.name.indexOf("typebutton") != -1)
         {
            setFilterType(param2.name.split(",")[1]);
         }
      }
      
      private function setActiveEffect(param1:CameraEffect) : void
      {
         if(_SafeStr_4917 != null)
         {
            _SafeStr_4917.turnOffHighlight();
         }
         _SafeStr_4917 = param1;
         _SafeStr_4917.setChosen(true);
         if(param1.usesEffectStrength())
         {
            _SafeStr_5289.enable();
            _SafeStr_5289.setValue(param1.value);
            updateSliderEffectInfo();
         }
         else
         {
            _SafeStr_5289.disable();
         }
         if(param1.allowsOnlyOneInstance())
         {
            turnOffOtherEffectsOfSameType(param1);
         }
         renderAllEffects();
      }
      
      private function turnOffOtherEffectsOfSameType(param1:CameraEffect) : void
      {
         for each(var _loc2_ in _SafeStr_5006)
         {
            if(_loc2_.type == param1.type && _loc2_ != param1)
            {
               _loc2_.setChosen(false);
            }
         }
      }
      
      private function setFilterType(param1:String) : void
      {
         if(_SafeStr_4917 != null)
         {
            _SafeStr_4917.turnOffHighlight();
         }
         _itemGrid.removeGridItems();
         for each(var _loc2_ in _SafeStr_5006)
         {
            if(_loc2_.type == param1)
            {
               _itemGrid.addGridItem(_loc2_.button);
            }
         }
         highlightSelectedButtonType(param1);
      }
      
      private function highlightSelectedButtonType(param1:String) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         for each(var _loc2_ in _SafeStr_6837)
         {
            _loc3_ = _loc2_.findChildByName("active_border");
            _loc3_.visible = _loc2_.name == "typebutton," + param1;
         }
      }
      
      private function renderAllEffects() : void
      {
         var _loc2_:ColorTransform = null;
         var _loc5_:Matrix = null;
         var _loc3_:BitmapData = null;
         var _loc1_:BitmapData = _SafeStr_7384.clone();
         if(_SafeStr_8068)
         {
            _loc5_ = new Matrix();
            _loc5_.a = 2;
            _loc5_.d = 2;
            _loc5_.tx = -_loc1_.width / 2;
            _loc5_.ty = -_loc1_.height / 2;
            _loc3_ = new BitmapData(_loc1_.width,_loc1_.height);
            _loc3_.draw(_loc1_,_loc5_);
            _loc1_ = _loc3_;
         }
         for each(var _loc4_ in _SafeStr_5006)
         {
            if(_loc4_.isOn)
            {
               if(_loc4_.type == "colormatrix")
               {
                  _loc1_.applyFilter(_loc1_,_loc1_.rect,new Point(0,0),_loc4_.getColorMatrixFilter());
               }
               if(_loc4_.type == "composite")
               {
                  _loc2_ = new ColorTransform(1,1,1,_loc4_.getEffectStrength());
                  _loc1_.draw(CameraFxPreloader.getImage(_loc4_.name),null,_loc2_,_loc4_.blendmode);
               }
            }
         }
         for each(var _loc6_ in _SafeStr_5006)
         {
            if(_loc6_.isOn && _loc6_.type == "frame")
            {
               _loc1_.draw(CameraFxPreloader.getImage(_loc6_.name));
            }
         }
         _SafeStr_4794.bitmap = _loc1_;
         _SafeStr_4794.invalidate();
      }
      
      protected function onClose(param1:WindowMouseEvent) : void
      {
         dispose();
      }
      
      public function setRenderedPhotoUrl(param1:String) : void
      {
         if(_SafeStr_4808)
         {
            _SafeStr_4808.setImageUrl(param1);
         }
      }
      
      public function getEffectDataJson() : String
      {
         var _loc2_:Object = null;
         var _loc1_:Vector.<Object> = new Vector.<Object>();
         for each(var _loc3_ in _SafeStr_5006)
         {
            if(_loc3_.isOn && _loc3_.type != "frame")
            {
               _loc2_ = {};
               _loc2_.name = _loc3_.name;
               _loc2_.alpha = int(_loc3_.getEffectStrength() * 255);
               _loc1_.push(_loc2_);
            }
         }
         for each(var _loc4_ in _SafeStr_5006)
         {
            if(_loc4_.isOn && _loc4_.type == "frame")
            {
               _loc2_ = {};
               _loc2_.name = _loc4_.name;
               _loc1_.push(_loc2_);
            }
         }
         return JSON.stringify(_loc1_);
      }
      
      public function getZoom() : int
      {
         return _SafeStr_8068 ? 2 : 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_75 = "_-MC"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1988 = "_-51a"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_3233 = "_-8D"
 * @identifier _SafeCls_3602 = "_-U2L"
 * @identifier _SafePkg_3032 = "_-A1R"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4794 = "_-Q2Q"
 * @identifier _SafeStr_4808 = "_-G2z"
 * @identifier _SafeStr_4917 = "_-i0"
 * @identifier _SafeStr_5006 = "_-61P"
 * @identifier _SafeStr_5289 = "_-hr"
 * @identifier _SafeStr_5439 = "_-114"
 * @identifier _SafeStr_6837 = "_-co"
 * @identifier _SafeStr_7193 = "_-L2A"
 * @identifier _SafeStr_7384 = "_-M2q"
 * @identifier _SafeStr_8068 = "_-F2D"
 * @identifier _SafeStr_9339 = "_-L1Q"
 */
