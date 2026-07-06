package com.sulake.habbo.ui.widget.furniture.externalimage
{
   import _SafePkg_1971.JSONDecoder;
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.assets.loaders.BitmapFileLoader;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowLinkEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.ExternalImageWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.AlertDialogCaption;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.room.object.IRoomObject;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.events.HTTPStatusEvent;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.text.TextField;
   
   public class ExternalImageWidget extends RoomWidgetBase
   {
      
      private static const TYPE_PHOTO_POSTER:String = "photo_poster";
      
      private static const TYPE_SELFIE:String = "selfie";
      
      private static const TYPE_LEGACY:String = "legacy";
      
      private static const HORIZONTAL_ITEM_SPACING:int = 10;
      
      private static const VERTICAL_SPACE:int = 71;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4702:_SafeCls_2133;
      
      private var _moderationText:_SafeCls_2117;
      
      private var _makeOwnButton:_SafeCls_1728;
      
      private var _SafeStr_4987:_SafeCls_1728;
      
      private var _SafeStr_7351:_SafeCls_1828;
      
      private var _bgBorder:_SafeCls_1728;
      
      private var _buttonContainer:_SafeCls_1828;
      
      private var _shareArea:_SafeCls_1828;
      
      private var _shareButton:_SafeCls_1728;
      
      private var _senderNameButton:IRegionWindow;
      
      private var _SafeStr_8160:ILabelWindow;
      
      private var _SafeStr_6114:TextField;
      
      private var _SafeStr_7509:ILabelWindow;
      
      private var _SafeStr_6847:BitmapFileLoader;
      
      private var _SafeStr_8256:Bitmap;
      
      private var _inventory:_SafeCls_588;
      
      private var _SafeStr_6273:int;
      
      private var _SafeStr_6399:String;
      
      private var _caption:String;
      
      private var _SafeStr_5658:int;
      
      private var _SafeStr_5877:String;
      
      private var _SafeStr_8083:_SafeCls_1828;
      
      private var _SafeStr_5707:String;
      
      private var _SafeStr_11415:_SafeCls_2133;
      
      private var _habboHelp:IHabboHelp;
      
      private var _roomEngine:IRoomEngine;
      
      private var reportWindow:_SafeCls_1828;
      
      private var _SafeStr_5029:int = 0;
      
      private var _SafeStr_8010:Boolean = false;
      
      private var _SafeStr_4617:_SafeCls_50;
      
      public function ExternalImageWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:_SafeCls_588, param6:IHabboHelp, param7:IRoomEngine, param8:_SafeCls_50)
      {
         var _loc9_:_SafeCls_1729 = null;
         super(param1,param2,param3,param4);
         _window = param2.buildFromXML(param3.getAssetByName("stories_image_widget_xml").content as XML) as _SafeCls_1828;
         ownHandler.widget = this;
         _SafeStr_4987 = _window.findChildByName("closebutton") as _SafeCls_1728;
         _SafeStr_4702 = _window.findChildByName("imageLoader") as _SafeCls_2133;
         _moderationText = _window.findChildByName("moderationText") as _SafeCls_2117;
         _moderationText.addEventListener("WE_LINK",onClickModerationInfoLink);
         _shareArea = _window.findChildByName("shareArea") as _SafeCls_1828;
         _SafeStr_7351 = _window.findChildByName("removeButtonContainer") as _SafeCls_1828;
         _makeOwnButton = _window.findChildByName("makeOwnButton") as _SafeCls_1728;
         _shareButton = _window.findChildByName("shareButtonContainer") as _SafeCls_1728;
         _bgBorder = _window.findChildByName("bgBorder") as _SafeCls_1728;
         _senderNameButton = _window.findChildByName("senderNameButton") as IRegionWindow;
         _SafeStr_8160 = _window.findChildByName("senderName") as ILabelWindow;
         _SafeStr_6114 = new TextField();
         if(ownHandler.container.roomSession.roomControllerLevel == 5)
         {
            _loc9_ = _window.findChildByName("name_copy_wrapper") as _SafeCls_1729;
            _SafeStr_6114.textColor = 10061943;
            _SafeStr_6114.text = "";
            _loc9_.setDisplayObject(_SafeStr_6114);
         }
         _SafeStr_7509 = _window.findChildByName("creationDate") as ILabelWindow;
         _buttonContainer = _window.findChildByName("buttonContainer") as _SafeCls_1828;
         _inventory = param5;
         _habboHelp = param6;
         _roomEngine = param7;
         _SafeStr_8083 = _window.findChildByName("reportButtonContainer") as _SafeCls_1828;
         _window.procedure = onWindowEvent;
         _window.center();
         _shareArea.visible = false;
         _SafeStr_4617 = param8;
         hide();
      }
      
      private function get ownHandler() : ExternalImageWidgetHandler
      {
         return _SafeStr_4574 as ExternalImageWidgetHandler;
      }
      
      public function showWithRoomObject(param1:IRoomObject) : void
      {
         _SafeStr_6273 = param1.getId();
         _SafeStr_5707 = param1.getType();
         _SafeStr_8010 = false;
         _SafeStr_7351.visible = ownHandler.hasRightsToRemove();
         if(getType() == "photo_poster")
         {
            _SafeStr_8083.visible = true;
         }
         else
         {
            _SafeStr_8083.visible = ownHandler.isSelfieReportingEnabled();
         }
         show(param1.getModel().getString("furniture_data"));
         var _loc2_:Vector.<IRoomObject> = getWallItemsOfCurrentTypeInRoom();
         if(_loc2_.indexOf(param1) != -1)
         {
            _SafeStr_5029 = _loc2_.indexOf(param1);
         }
      }
      
      public function showWithFurniID(param1:int) : void
      {
         var _loc2_:_SafeCls_2039 = _inventory.getWallItemById(param1);
         if(_loc2_)
         {
            _SafeStr_6273 = param1;
            _SafeStr_5707 = _roomEngine.getWallItemType(_loc2_.type);
            _SafeStr_8010 = true;
            _SafeStr_7351.visible = false;
            _SafeStr_8083.visible = false;
            show(_loc2_.stuffData.getLegacyString());
         }
      }
      
      private function show(param1:String) : void
      {
         if(ownHandler.storiesImageUrlBase == "disabled")
         {
            return;
         }
         clearImage();
         if(param1 != null)
         {
            readFurniJson(param1);
         }
      }
      
      private function showNext() : void
      {
         var _loc1_:Vector.<IRoomObject> = getWallItemsOfCurrentTypeInRoom();
         if(_loc1_.length > 0)
         {
            _SafeStr_5029 = _SafeStr_5029 + 1;
            if(_SafeStr_5029 > _loc1_.length - 1)
            {
               _SafeStr_5029 = 0;
            }
            showWithRoomObject(_loc1_[_SafeStr_5029]);
         }
      }
      
      private function showPrevious() : void
      {
         var _loc1_:Vector.<IRoomObject> = getWallItemsOfCurrentTypeInRoom();
         if(_loc1_.length > 0)
         {
            _SafeStr_5029 = _SafeStr_5029 - 1;
            if(_SafeStr_5029 < 0)
            {
               _SafeStr_5029 = _loc1_.length - 1;
            }
            showWithRoomObject(_loc1_[_SafeStr_5029]);
         }
      }
      
      private function getWallItemsOfCurrentTypeInRoom() : Vector.<IRoomObject>
      {
         var _loc2_:Vector.<IRoomObject> = new Vector.<IRoomObject>();
         var _loc3_:Array = _roomEngine.getObjectsByCategory(20);
         for each(var _loc1_ in _loc3_)
         {
            if(_loc1_.getType() == _SafeStr_5707)
            {
               _loc2_.push(_loc1_);
            }
         }
         return _loc2_;
      }
      
      private function clearImage() : void
      {
         _SafeStr_6399 = null;
         _caption = "";
         var _loc1_:ITextWindow = _window.findChildByName("captionText") as ITextWindow;
         _loc1_.text = "";
         _senderNameButton.visible = false;
         _SafeStr_5658 = 0;
         _SafeStr_8160.caption = "";
         _SafeStr_6114.text = "";
         _SafeStr_7509.caption = "";
         _SafeStr_5877 = null;
         _moderationText.visible = false;
         drawImage(new Bitmap(new BitmapData(_SafeStr_4702.width - 2,_SafeStr_4702.height - 2,false,0)));
      }
      
      private function readFurniJson(param1:String) : void
      {
         try
         {
            _SafeStr_6399 = new JSONDecoder(param1,false).getValue().id;
            if(_SafeStr_6399)
            {
               loadExternalData();
               return;
            }
            loadPhoto(param1,getImageUrl(new JSONDecoder(param1,false).getValue()));
         }
         catch(error:Error)
         {
         }
      }
      
      private function getImageUrl(param1:Object) : String
      {
         var _loc3_:String = null;
         var _loc2_:String = getJsonValue(param1,"w","url");
         if(_loc2_.indexOf("http") != 0)
         {
            _loc3_ = "postcards/selfie/";
            if(getType() == "photo_poster")
            {
               _loc3_ = "";
            }
            if(_loc2_.indexOf(".png") == -1)
            {
               _loc2_ += ".png";
            }
            _loc2_ = ownHandler.storiesImageUrlBase + _loc3_ + _loc2_;
         }
         return _loc2_;
      }
      
      private function loadPhoto(param1:String, param2:String) : void
      {
         var _loc8_:Object = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc10_:String = null;
         var _loc7_:ITextWindow = null;
         try
         {
            _loc8_ = new JSONDecoder(param1,false).getValue();
         }
         catch(error:Error)
         {
            return;
         }
         if(!param2)
         {
            param2 = getImageUrl(_loc8_);
         }
         _SafeStr_6847 = new BitmapFileLoader("image/png",new URLRequest(param2));
         _SafeStr_6847.addEventListener("AssetLoaderEventComplete",onImageLoaded);
         var _loc4_:String = getJsonValue(_loc8_,"n","creator_name");
         var _loc5_:String = getJsonValue(_loc8_,"s","creator_id");
         var _loc11_:String = getJsonValue(_loc8_,"u","unique_id");
         var _loc6_:String = getJsonValue(_loc8_,"t","time");
         var _loc9_:Date = new Date(Number(_loc6_));
         if(_loc4_)
         {
            _SafeStr_8160.caption = _loc4_;
            _senderNameButton.visible = true;
            _SafeStr_6114.text = _loc4_;
            _SafeStr_5658 = int(_loc5_);
            _SafeStr_7509.caption = _loc9_.date + "-" + (_loc9_.month + 1) + "-" + _loc9_.fullYear;
         }
         if(ownHandler.storiesImageShareUrl && ownHandler.storiesImageShareUrl.length > 4)
         {
            _loc3_ = _window.findChildByName("urlField") as _SafeCls_1728;
            _loc10_ = ownHandler.storiesImageShareUrl.replace("%id%",_loc11_);
            _loc3_.caption = _loc10_;
            _SafeStr_5877 = _loc10_;
         }
         _caption = getJsonValue(_loc8_,"m","caption");
         if(_caption)
         {
            _loc7_ = _window.findChildByName("captionText") as ITextWindow;
            _loc7_.text = _caption;
         }
      }
      
      private function getJsonValue(param1:Object, param2:String, param3:String = null) : String
      {
         var _loc4_:String = null;
         _loc4_ = param1[param2];
         if(!_loc4_ && param3)
         {
            _loc4_ = param1[param3];
         }
         return _loc4_;
      }
      
      private function onImageLoaded(param1:AssetLoaderEvent) : void
      {
         var _loc2_:Bitmap = null;
         if(_SafeStr_6847)
         {
            _loc2_ = _SafeStr_6847.content as Bitmap;
            if(_loc2_)
            {
               _SafeStr_4702.width = _loc2_.width + 2;
               _SafeStr_4702.height = _loc2_.height + 2;
               drawImage(_loc2_);
            }
         }
      }
      
      private function drawImage(param1:Bitmap) : void
      {
         _SafeStr_8256 = param1;
         _SafeStr_4702.bitmap = new BitmapData(_SafeStr_4702.width,_SafeStr_4702.height,true,0);
         _window.visible = true;
         var _loc3_:_SafeCls_1728 = _window.findChildByName("previousButton");
         var _loc2_:_SafeCls_1728 = _window.findChildByName("nextButton");
         _loc3_.x = 10;
         _bgBorder.y = _bgBorder.x = 0;
         _SafeStr_4702.x = 10 * 2 + _loc3_.width;
         _SafeStr_4702.y = 71;
         _bgBorder.height = _window.height = _SafeStr_4702.height + 71 * 2;
         _bgBorder.width = _window.width = _SafeStr_4702.width + 10 * 4 + _loc3_.width * 2;
         _senderNameButton.x = _SafeStr_4702.right - _senderNameButton.width - 3;
         _senderNameButton.y = _SafeStr_4702.bottom + 3;
         _SafeStr_7509.x = _SafeStr_4702.x + 3;
         _SafeStr_7509.y = _senderNameButton.y = _SafeStr_4702.bottom;
         _buttonContainer.y = 0;
         _buttonContainer.x = _bgBorder.right - _buttonContainer.width;
         _loc2_.x = _SafeStr_4702.right + 10;
         if(_SafeStr_8010)
         {
            _loc2_.visible = _loc3_.visible = false;
         }
         else
         {
            _loc2_.visible = _loc3_.visible = getWallItemsOfCurrentTypeInRoom().length > 1;
         }
         var _loc4_:Matrix = new Matrix();
         var _loc5_:ColorTransform = new ColorTransform();
         _loc5_.color = 0;
         _loc4_.ty += 1;
         _SafeStr_4702.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.tx += 1;
         _loc4_.ty -= 1;
         _SafeStr_4702.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.ty += 2;
         _SafeStr_4702.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.ty -= 1;
         _loc4_.tx += 1;
         _SafeStr_4702.bitmap.draw(param1,_loc4_,_loc5_);
         _loc4_.tx -= 1;
         _SafeStr_4702.bitmap.draw(param1,_loc4_);
         _window.activate();
         updateWindowPosition();
      }
      
      private function loadExternalData() : void
      {
         var _loc2_:String = ownHandler.extraDataServiceUrl + _SafeStr_6399;
         var _loc1_:URLLoader = new URLLoader(new URLRequest(_loc2_));
         _loc1_.addEventListener("httpStatus",onExternalDataHttpStatus);
         _loc1_.addEventListener("complete",onExternalDataLoaded);
         _loc1_.addEventListener("ioError",onExternalDataError);
      }
      
      private function onExternalDataHttpStatus(param1:HTTPStatusEvent) : void
      {
         if(param1.status == 403 && ownHandler.hasRightsToRemove())
         {
            _moderationText.visible = true;
         }
      }
      
      private function onExternalDataError(param1:Event) : void
      {
         if(!_moderationText.visible)
         {
            _SafeCls_51.log("Extra data loading failed: " + param1.toString());
         }
      }
      
      private function onExternalDataLoaded(param1:Event) : void
      {
         var _loc2_:String = URLLoader(param1.target).data;
         if(_loc2_.length == 0)
         {
            return;
         }
         loadPhoto(_loc2_,null);
      }
      
      override public function dispose() : void
      {
         if(!_window)
         {
            return;
         }
         _SafeStr_4702 = null;
         _SafeStr_4987 = null;
         _bgBorder = null;
         _makeOwnButton = null;
         _SafeStr_7351 = null;
         _SafeStr_6847 = null;
         _inventory = null;
         _habboHelp = null;
         _roomEngine = null;
         _SafeStr_5658 = 0;
         _senderNameButton = null;
         _SafeStr_6114 = null;
         _buttonContainer = null;
         _shareArea = null;
         _window.procedure = null;
         _window.dispose();
         _SafeStr_4617 = null;
         super.dispose();
         if(reportWindow)
         {
            reportWindow.destroy();
         }
      }
      
      public function hide() : void
      {
         _window.visible = false;
      }
      
      private function updateWindowPosition() : void
      {
         if(!_SafeStr_8256)
         {
            _window.center();
            return;
         }
         var _loc5_:Stage = _SafeStr_4617.context.displayObjectContainer.stage;
         var _loc1_:Number = (_loc5_.stageWidth - 100) / _SafeStr_8256.width;
         var _loc3_:Number = (_loc5_.stageHeight - 200) / _SafeStr_8256.height;
         if(_loc1_ < 1)
         {
            _window.x = 50;
         }
         else
         {
            _window.x = (_loc5_.stageWidth - _window.width) * 0.5;
         }
         if(_loc3_ < 1)
         {
            _window.y = 50;
         }
         else
         {
            _window.y = (_loc5_.stageHeight - _window.height) * 0.5;
         }
         var _loc4_:_SafeCls_1728 = _window.findChildByName("previousButton");
         var _loc2_:_SafeCls_1728 = _window.findChildByName("nextButton");
         var _loc6_:int = _SafeStr_4617.context.displayObjectContainer.stage.stageHeight;
         if(_bgBorder.height > _loc6_)
         {
            _loc4_.y = _loc2_.y = _loc6_ / 2 - _loc4_.height / 2;
         }
         else
         {
            _loc4_.y = _loc2_.y = _bgBorder.height / 2 - _loc4_.height / 2;
         }
      }
      
      private function onWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1786 = null;
         var _loc4_:HabboToolbarEvent = null;
         var _loc5_:ITextFieldWindow = null;
         if(param2 == _window)
         {
            var _loc6_:String = param1.type;
            if("WE_PARENT_RESIZED" === _loc6_)
            {
               updateWindowPosition();
            }
         }
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "closebutton":
               hide();
               break;
            case "removebutton":
               _loc3_ = windowManager.confirm(_SafeStr_4683.getLocalization("inventory.remove.external_image_wallitem_header"),_SafeStr_4683.getLocalization("inventory.remove.external_image_wallitem_body"),0,onDeleteConfirm);
               _loc3_.setButtonCaption(16,new AlertDialogCaption(_SafeStr_4683.getLocalization("inventory.remove.external_image_wallitem_delete"),"",true));
               break;
            case "makeOwnButton":
               if(getType() == "photo_poster")
               {
                  _loc4_ = new HabboToolbarEvent("HTE_ICON_CAMERA");
                  _loc4_.iconName = "imageWidgetMakeOwn";
                  ownHandler.container.toolbar.events.dispatchEvent(_loc4_);
                  hide();
                  break;
               }
               if(_SafeStr_4617.getInteger("spaweb",0) == 1)
               {
                  HabboWebTools.openPage("/stories/cards/selfie/edit");
                  break;
               }
               _SafeStr_4617.context.createLinkEvent("games/play/elisa_habbo_stories?ref=btn_selfie_myo");
               break;
            case "shareButton":
               _shareArea.visible = true;
               HabboTracking.getInstance().trackEventLog("Stories","shareopened","stories.share.clicked",_SafeStr_5707);
               break;
            case "twitterShare":
               navigateToURL(new URLRequest("http://www.twitter.com/share?url=" + _SafeStr_5877),"_blank");
               HabboTracking.getInstance().trackEventLog("Stories","twitter","stories.share.clicked",_SafeStr_5707);
               break;
            case "fbShare":
               navigateToURL(new URLRequest("https://www.facebook.com/sharer/sharer.php?u=" + _SafeStr_5877),"_blank");
               HabboTracking.getInstance().trackEventLog("Stories","facebook","stories.share.clicked",_SafeStr_5707);
               break;
            case "senderNameButton":
               ownHandler.sendMessage(new _SafeCls_2154(_SafeStr_5658));
               break;
            case "urlField":
               _loc5_ = _window.findChildByName("urlField") as ITextFieldWindow;
               _loc5_.setSelection(0,_loc5_.length);
               HabboTracking.getInstance().trackEventLog("Stories","fieldselected","stories.share.clicked",_SafeStr_5707);
               break;
            case "reportButton":
               openReportImage();
               break;
            case "nextButton":
               showNext();
               break;
            case "previousButton":
               showPrevious();
         }
      }
      
      private function onClickModerationInfoLink(param1:WindowLinkEvent) : void
      {
         if(param1 != null && !StringUtil.isBlank(param1.link))
         {
            navigateToURL(new URLRequest(param1.link),"_blank");
         }
      }
      
      private function openReportImage() : void
      {
         _habboHelp.startPhotoReportingInNewCfhFlow(_SafeStr_5658,_SafeStr_8160.caption,_SafeStr_6399,_SafeStr_6273);
      }
      
      private function getType() : String
      {
         switch(_SafeStr_5707)
         {
            case "external_image_wallitem_poster":
            case "external_image_wallitem_poster_small":
               return "photo_poster";
            case "external_image_wallitem":
               return "selfie";
            default:
               return "legacy";
         }
      }
      
      private function onReportWindowEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         var _loc9_:_SafeCls_1728 = null;
         var _loc8_:ISelectableWindow = null;
         var _loc6_:String = null;
         var _loc4_:_SafeCls_1728 = null;
         var _loc7_:IIlluminaInputWidget = null;
         var _loc5_:Boolean = false;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               reportWindow.destroy();
               break;
            case "report_confirm":
               _loc3_ = 0;
               _loc9_ = reportWindow.findChildByName("reporting_reason");
               if(_loc9_ != null)
               {
                  _loc8_ = ISelectorWindow(_loc9_).getSelected();
                  if(_loc8_ != null)
                  {
                     _loc3_ = int(_loc8_.name);
                  }
               }
               _loc6_ = null;
               _loc4_ = reportWindow.findChildByName("input_widget");
               if(_loc4_ != null)
               {
                  _loc7_ = (_loc4_ as _SafeCls_2270).widget as IIlluminaInputWidget;
                  _loc6_ = _loc7_.message;
               }
               if(!_SafeStr_5877)
               {
                  _SafeStr_5877 = "url not available";
               }
               if(getType() == "photo_poster")
               {
                  _loc5_ = _habboHelp.reportPhoto(_SafeStr_6399,_loc3_,_roomEngine.activeRoomId,_SafeStr_5658,_SafeStr_6273);
               }
               else
               {
                  _loc5_ = _habboHelp.reportSelfie(_SafeStr_5877,_loc6_,_roomEngine.activeRoomId,_SafeStr_5658,_SafeStr_6273);
               }
               if(_loc5_)
               {
                  reportWindow.destroy();
               }
         }
      }
      
      private function onDeleteConfirm(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            ownHandler.deleteCard(_SafeStr_6273);
         }
      }
      
      override public function release() : void
      {
         hide();
         super.release();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1971 = "_-31o"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4683 = "_-61a"
 * @identifier _SafeStr_4702 = "_-M2v"
 * @identifier _SafeStr_4987 = "_-s13"
 * @identifier _SafeStr_5029 = "_-J1I"
 * @identifier _SafeStr_5658 = "_-E1q"
 * @identifier _SafeStr_5707 = "_-h11"
 * @identifier _SafeStr_5877 = "_-l3"
 * @identifier _SafeStr_6114 = "_-f1O"
 * @identifier _SafeStr_6273 = "_-EQ"
 * @identifier _SafeStr_6399 = "_-l1Y"
 * @identifier _SafeStr_6847 = "_-6M"
 * @identifier _SafeStr_7351 = "_-9p"
 * @identifier _SafeStr_7509 = "_-92I"
 * @identifier _SafeStr_8010 = "_-aw"
 * @identifier _SafeStr_8083 = "_-mA"
 * @identifier _SafeStr_8160 = "_-b14"
 * @identifier _SafeStr_8256 = "_-BT"
 * @identifier _SafeStr_11415 = "_-k1Q"
 */
