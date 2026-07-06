package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_2028;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.tracking.HabboTracking;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetFurniActionMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetMessage;
   import com.sulake.habbo.ui.widget.messages.RoomWidgetUserActionMessage;
   import com.sulake.habbo.window.widgets.IRarityItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2433;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class InfoStandPetView
   {
      
      private static const STATUS_BAR_WIDTH:int = 162;
      
      private static const STATUS_BAR_HEIGTH:int = 16;
      
      private static const STATUS_BAR_HIGHLIGHT_HEIGHT:int = 4;
      
      private static const STATUS_BAR_BORDER_COLOR:uint = 14342874;
      
      private static const STATUS_BAR_BG_COLOR:uint = 3815994;
      
      private static const STATUS_BAR_HAPPINESS_HIGHLIGHT_COLOR:uint = 2085362;
      
      private static const STATUS_BAR_HAPPINESS_CONTENT_COLOR:uint = 39616;
      
      private static const STATUS_BAR_EXPERIENCE_HIGHLIGHT_COLOR:uint = 10513106;
      
      private static const STATUS_BAR_EXPERIENCE_CONTENT_COLOR:uint = 8734654;
      
      private static const STATUS_BAR_ENERGY_HIGHLIGHT_COLOR:uint = 9094430;
      
      private static const STATUS_BAR_ENERGY_CONTENT_COLOR:uint = 6200576;
      
      private static const STATUS_BAR_WELLBEING_HIGHLIGHT_COLOR:uint = 9094430;
      
      private static const STATUS_BAR_WELLBEING_CONTENT_COLOR:uint = 6200576;
      
      private static const STATE_HAPPINESS:String = "happiness";
      
      private static const STATE_EXPERIENCE:String = "experience";
      
      private static const STATE_ENERGY:String = "energy";
      
      private static const STATE_WELLBEING:String = "wellbeing";
      
      private static const STATE_GROWTH:String = "growth";
      
      private static const BUTTONS_MAX_WIDTH:int = 250;
      
      private static const BUTTON_HEIGHT:int = 25;
      
      private static const BUTTON_MARGIN:int = 5;
      
      private var _catalog:IHabboCatalog;
      
      private var _habboTracking:_SafeCls_72;
      
      private var _SafeStr_4549:InfoStandWidget;
      
      private var _window:IItemListWindow;
      
      private var _SafeStr_4558:_SafeCls_2254;
      
      private var _buttonsContainer:_SafeCls_1828;
      
      private var _SafeStr_4641:IItemListWindow;
      
      private var _SafeStr_4707:PetCommandTool;
      
      private var _SafeStr_4853:_SafeCls_481;
      
      private var _SafeStr_5975:int;
      
      public function InfoStandPetView(param1:InfoStandWidget, param2:String, param3:IHabboCatalog)
      {
         super();
         _SafeStr_4549 = param1;
         _catalog = param3;
         _habboTracking = HabboTracking.getInstance();
         createWindow(param2);
         _SafeStr_4853 = new _SafeCls_481();
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
         _catalog = null;
         _habboTracking = null;
         _SafeStr_4558 = null;
         _buttonsContainer = null;
         _SafeStr_4641 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
         if(_SafeStr_4707)
         {
            _SafeStr_4707.dispose();
         }
         _SafeStr_4707 = null;
         if(_SafeStr_4853)
         {
            _SafeStr_4853.dispose();
            _SafeStr_4853 = null;
         }
      }
      
      public function get window() : IItemListWindow
      {
         return _window;
      }
      
      private function updateWindow() : void
      {
         if(_SafeStr_4641 == null || _SafeStr_4558 == null || _buttonsContainer == null)
         {
            return;
         }
         _buttonsContainer.width = _buttonsContainer.width;
         _buttonsContainer.visible = _buttonsContainer.width > 0;
         _SafeStr_4641.height = _SafeStr_4641.scrollableRegion.height;
         _SafeStr_4558.height = _SafeStr_4641.height + 20;
         _window.width = Math.max(_SafeStr_4558.width,_buttonsContainer.width);
         _window.height = _window.scrollableRegion.height;
         if(_SafeStr_4558.width < _buttonsContainer.width)
         {
            _SafeStr_4558.x = _window.width - _SafeStr_4558.width;
            _buttonsContainer.x = 0;
         }
         else
         {
            _buttonsContainer.x = _window.width - _buttonsContainer.width;
            _SafeStr_4558.x = 0;
         }
         _SafeStr_4549.refreshContainer();
      }
      
      public function updateImage(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_5975 == param1)
         {
            image = param2;
            updateWindow();
            updatePetCommandToolImage(param2);
         }
      }
      
      private function updatePetCommandToolImage(param1:BitmapData) : void
      {
         if(_SafeStr_4707 != null)
         {
            _SafeStr_4707.updatePetImage(param1);
         }
      }
      
      public function update(param1:InfoStandPetData) : void
      {
         var _loc6_:String = null;
         var _loc2_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:int = 0;
         var _loc7_:Number = NaN;
         name = param1.name;
         image = param1.image;
         ownerName = param1.ownerName;
         breedText = _SafeStr_4549.localizations.getLocalization(getBreedLocalizationKey(param1.type,param1.breedId));
         updatePetRespect(param1.petRespect,param1.type != 16);
         ageText = param1.age;
         setLevelText(param1.level,param1.levelMax,param1.type != 16);
         setSpecialSkillLevel(param1.level,param1.skillTresholds,param1.type);
         setRarityLevel(param1.rarityLevel,param1.type);
         if(param1.type == 16)
         {
            showStatusContainer("default",false);
            showStatusContainer("monsterplant",true);
            _loc6_ = _SafeCls_4062.formatSeconds(param1.remainingWellBeingSeconds);
            updateStateElement("wellbeing",param1.remainingWellBeingSeconds,param1.maxWellBeingSeconds,6200576,9094430,_loc6_);
            updateStateWidget("growth",param1.remainingGrowingSeconds);
            showButton("petrespect",false);
            if(param1.energy > 0)
            {
               _loc2_ = param1.energy as Number;
               _loc9_ = param1.energyMax as Number;
               showButton("pettreat",_loc2_ / _loc9_ < 0.98);
            }
            else
            {
               showButton("pettreat",false);
            }
            showButton("train",false);
            showButton("buy_food",false);
            showButton("kick",false);
            showButton("pick",param1.canRemovePet);
            showRarityItem(param1.rarityLevel >= 0,param1);
         }
         else
         {
            showStatusContainer("default",true);
            showStatusContainer("monsterplant",false);
            showButton("petrespect",true);
            showButton("pettreat",false);
            showButton("train",param1.isOwnPet);
            showButton("pick",param1.isOwnPet);
            showButton("buy_food",true);
            showButton("kick",param1.canRemovePet);
            updateStateElement("happiness",param1.nutrition,param1.nutritionMax,39616,2085362);
            updateStateElement("experience",param1.experience,param1.experienceMax,8734654,10513106);
            updateStateElement("energy",param1.energy,param1.energyMax,6200576,9094430);
            updateRespectButton();
         }
         var _loc11_:IRoomSession = _SafeStr_4549.handler.container.roomSession;
         var _loc5_:Boolean = _loc11_ != null && _loc11_.playTestMode;
         var _loc3_:int = _loc11_.roomControllerLevel;
         var _loc8_:Boolean = _SafeStr_4549.handler.container.sessionDataManager.isAnyRoomController;
         var _loc4_:Boolean = !_loc5_ && (_loc3_ >= 1 || param1.isOwnPet || _loc8_);
         showButton("move",_loc4_ && param1.type == 16);
         showButton("rotate",_loc4_ && param1.type == 16);
         updateWindow();
         _SafeStr_5975 = param1.id;
         _SafeStr_4853.remove(param1.id);
         _SafeStr_4853.add(param1.id,param1);
         if(_SafeStr_4707 && _SafeStr_4707.isVisible() && param1.isOwnPet)
         {
            _loc10_ = getLowerSkillTreshold(param1.level,param1.skillTresholds);
            _loc7_ = param1.experience / param1.experienceMax;
            _SafeStr_4707.showCommandToolForPet(param1.id,param1.name,param1.image,param1.type,param1.level - _loc10_,_loc7_,getUpperSkillTreshold(param1.level,param1.skillTresholds) - _loc10_,param1.skillTresholds);
         }
      }
      
      private function setRarityLevel(param1:int, param2:int) : void
      {
         var _loc6_:Array = [16,26];
         var _loc5_:String = param2 != 16 ? "default" : "monsterplant";
         var _loc3_:IItemListWindow = getStatusContainer(_loc5_);
         var _loc4_:ITextWindow = _loc3_.getListItemByName("status_rarity_level") as ITextWindow;
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.visible = _loc6_.indexOf(param2) > -1;
         _SafeStr_4549.localizations.registerParameter("infostand.pet.text.raritylevel","level",_SafeStr_4549.localizations.getLocalization("infostand.pet.raritylevel." + param1));
         updateWindow();
      }
      
      public function getCurrentPetId() : int
      {
         return _SafeStr_5975;
      }
      
      public function updateEnabledTrainingCommands(param1:int, param2:CommandConfiguration) : void
      {
         if(_SafeStr_4707 == null)
         {
            return;
         }
         _SafeStr_4707.setEnabledCommands(param1,param2);
      }
      
      private function getBreedLocalizationKey(param1:int, param2:int) : String
      {
         return "pet.breed." + param1 + "." + param2;
      }
      
      private function createPercentageBar(param1:int, param2:int, param3:uint, param4:uint) : BitmapData
      {
         param2 = Math.max(param2,1);
         param1 = Math.max(param1,0);
         if(param1 > param2)
         {
            param1 = param2;
         }
         var _loc10_:Number = param1 / param2;
         var _loc7_:BitmapData = new BitmapData(162,16,false);
         _loc7_.fillRect(new Rectangle(0,0,_loc7_.width,_loc7_.height),14342874);
         var _loc8_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2);
         _loc7_.fillRect(_loc8_,3815994);
         var _loc6_:Rectangle = new Rectangle(1,1 + 4,_loc7_.width - 1 * 2,_loc7_.height - 1 * 2 - 4);
         _loc6_.width = _loc10_ * _loc6_.width;
         _loc7_.fillRect(_loc6_,param3);
         var _loc5_:Rectangle = new Rectangle(1,1,_loc7_.width - 1 * 2,4);
         _loc5_.width = _loc10_ * _loc5_.width;
         _loc7_.fillRect(_loc5_,param4);
         return _loc7_;
      }
      
      public function openTrainView() : void
      {
         var _loc3_:int = 0;
         var _loc2_:Number = NaN;
         if(_SafeStr_4707 == null)
         {
            _SafeStr_4707 = new PetCommandTool(_SafeStr_4549);
         }
         var _loc1_:InfoStandPetData = _SafeStr_4853.getValue(_SafeStr_5975) as InfoStandPetData;
         if(_loc1_ != null)
         {
            _SafeStr_4707.showWindow(true);
            _loc3_ = getLowerSkillTreshold(_loc1_.level,_loc1_.skillTresholds);
            _loc2_ = _loc1_.experience / _loc1_.experienceMax;
            _SafeStr_4707.showCommandToolForPet(_loc1_.id,_loc1_.name,_loc1_.image,_loc1_.type,_loc1_.level - _loc3_,_loc2_,getUpperSkillTreshold(_loc1_.level,_loc1_.skillTresholds) - _loc3_,_loc1_.skillTresholds);
         }
      }
      
      public function closeTrainView() : void
      {
         if(_SafeStr_4707 && _SafeStr_4707.getPetId() == _SafeStr_5975)
         {
            _SafeStr_4707.showWindow(false);
         }
      }
      
      private function createWindow(param1:String) : void
      {
         var _loc22_:BitmapDataAsset = null;
         var _loc20_:BitmapData = null;
         var _loc14_:BitmapDataAsset = null;
         var _loc9_:BitmapData = null;
         var _loc2_:BitmapDataAsset = null;
         var _loc4_:BitmapData = null;
         var _loc11_:BitmapDataAsset = null;
         var _loc3_:BitmapData = null;
         var _loc10_:BitmapDataAsset = null;
         var _loc7_:BitmapData = null;
         var _loc8_:BitmapDataAsset = null;
         var _loc5_:BitmapData = null;
         var _loc18_:XmlAsset = _SafeStr_4549.assets.getAssetByName("pet_view") as XmlAsset;
         _window = _SafeStr_4549.windowManager.buildFromXML(_loc18_.content as XML) as IItemListWindow;
         if(_window == null)
         {
            throw new Error("Failed to construct window from XML!");
         }
         _SafeStr_4558 = _window.getListItemByName("info_border") as _SafeCls_2254;
         if(_SafeStr_4558 != null)
         {
            _SafeStr_4641 = _SafeStr_4558.findChildByName("infostand_element_list") as IItemListWindow;
         }
         _window.name = param1;
         _SafeStr_4549.mainContainer.addChild(_window);
         var _loc16_:_SafeCls_1728 = _SafeStr_4558.findChildByTag("close");
         if(_loc16_ != null)
         {
            _loc16_.addEventListener("WME_CLICK",onClose);
         }
         _buttonsContainer = _window.getListItemByName("button_list") as _SafeCls_1828;
         if(_buttonsContainer == null)
         {
            return;
         }
         var _loc6_:Array = [];
         _buttonsContainer.groupChildrenWithTag("CMD_BUTTON",_loc6_,-1);
         for each(var _loc15_ in _loc6_)
         {
            _loc15_.addEventListener("WME_CLICK",onButtonClicked);
         }
         var _loc19_:_SafeCls_2133 = _SafeStr_4558.findChildByName("petrespect_icon") as _SafeCls_2133;
         if(_loc19_ != null)
         {
            _loc22_ = _SafeStr_4549.assets.getAssetByName("icon_petrespect") as BitmapDataAsset;
            _loc20_ = _loc22_.content as BitmapData;
            _loc19_.bitmap = _loc20_.clone();
         }
         var _loc24_:_SafeCls_2133 = _SafeStr_4558.findChildByName("status_happiness_icon") as _SafeCls_2133;
         if(_loc24_ != null)
         {
            _loc14_ = _SafeStr_4549.assets.getAssetByName("icon_pet_happiness") as BitmapDataAsset;
            _loc9_ = _loc14_.content as BitmapData;
            _loc24_.bitmap = _loc9_.clone();
         }
         var _loc17_:_SafeCls_2133 = _SafeStr_4558.findChildByName("status_experience_icon") as _SafeCls_2133;
         if(_loc17_ != null)
         {
            _loc2_ = _SafeStr_4549.assets.getAssetByName("icon_pet_experience") as BitmapDataAsset;
            _loc4_ = _loc2_.content as BitmapData;
            _loc17_.bitmap = _loc4_.clone();
         }
         var _loc21_:_SafeCls_2133 = _SafeStr_4558.findChildByName("status_energy_icon") as _SafeCls_2133;
         if(_loc21_ != null)
         {
            _loc11_ = _SafeStr_4549.assets.getAssetByName("icon_pet_energy") as BitmapDataAsset;
            _loc3_ = _loc11_.content as BitmapData;
            _loc21_.bitmap = _loc3_.clone();
         }
         var _loc13_:_SafeCls_2133 = _SafeStr_4558.findChildByName("skill_level_indicator") as _SafeCls_2133;
         if(_loc13_ != null)
         {
            _loc10_ = _SafeStr_4549.assets.getAssetByName("pet_skill_level_0") as BitmapDataAsset;
            _loc7_ = _loc10_.content as BitmapData;
            _loc13_.bitmap = _loc7_.clone();
         }
         var _loc12_:_SafeCls_2133 = _SafeStr_4558.findChildByName("status_wellbeing_icon") as _SafeCls_2133;
         if(_loc12_ != null)
         {
            _loc8_ = _SafeStr_4549.assets.getAssetByName("icon_pet_wellbeing") as BitmapDataAsset;
            _loc5_ = _loc8_.content as BitmapData;
            _loc12_.bitmap = _loc5_.clone();
         }
         for each(var _loc23_ in _loc6_)
         {
            if(_loc23_.parent)
            {
               _loc23_.parent.width = _loc23_.width;
            }
            _loc23_.addEventListener("WE_RESIZED",onButtonResized);
         }
      }
      
      private function set name(param1:String) : void
      {
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("name_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         _loc2_.visible = true;
      }
      
      private function set image(param1:BitmapData) : void
      {
         if(_SafeStr_4641 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("image_container") as _SafeCls_1828;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_2133 = _loc2_.findChildByName("avatar_image") as _SafeCls_2133;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:BitmapData = new BitmapData(_loc4_.width,_loc4_.height,true,0);
         var _loc5_:Point = new Point(0,0);
         _loc5_.x = Math.round((_loc4_.width - param1.width) / 2);
         _loc5_.y = Math.round((_loc4_.height - param1.height) / 2);
         _loc3_.copyPixels(param1,param1.rect,_loc5_);
         _loc4_.bitmap = _loc3_;
         _loc4_.invalidate();
         updateWindow();
      }
      
      private function setLevelText(param1:int, param2:int, param3:Boolean = true) : void
      {
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("image_container") as _SafeCls_1828;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:ITextWindow = _loc5_.findChildByName("level_text") as ITextWindow;
         if(_loc4_ == null)
         {
            return;
         }
         _loc4_.visible = param3;
         _SafeStr_4549.localizations.registerParameter("pet.level","level",param1.toString());
         _SafeStr_4549.localizations.registerParameter("pet.level","maxlevel",param2.toString());
         updateWindow();
      }
      
      private function setSpecialSkillLevel(param1:int, param2:Array, param3:int) : void
      {
         var _loc9_:int = 0;
         var _loc10_:BitmapDataAsset = null;
         var _loc6_:BitmapData = null;
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("image_container") as _SafeCls_1828;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:_SafeCls_1728 = _loc4_.findChildByName("status_skill_text");
         _loc5_.visible = _SafeStr_4549.config.getBoolean("pet.enhancements.enabled") && param3 == 15;
         var _loc7_:ITextWindow = _loc4_.findChildByName("status_skill_text") as ITextWindow;
         if(_loc7_ != null)
         {
            _loc7_.caption = "${infostand.pet.text.skill." + param3 + "}";
         }
         var _loc8_:_SafeCls_2133 = _loc4_.findChildByName("skill_level_indicator") as _SafeCls_2133;
         if(_loc8_ != null)
         {
            _loc8_.visible = _SafeStr_4549.config.getBoolean("pet.enhancements.enabled") && param3 == 15;
            _loc9_ = getSkillLevelIndex(param1,param2);
            _loc10_ = _SafeStr_4549.assets.getAssetByName("pet_skill_level_" + _loc9_) as BitmapDataAsset;
            _loc6_ = _loc10_.content as BitmapData;
            _loc8_.bitmap = _loc6_.clone();
         }
         updateWindow();
      }
      
      private function set ownerName(param1:String) : void
      {
         _SafeStr_4549.localizations.registerParameter("infostand.text.petowner","name",param1);
         updateWindow();
      }
      
      private function set breedText(param1:String) : void
      {
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("breed_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.text = param1;
         updateWindow();
      }
      
      private function set ageText(param1:int) : void
      {
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc2_:ITextWindow = _SafeStr_4641.getListItemByName("age_text") as ITextWindow;
         if(_loc2_ == null)
         {
            return;
         }
         _SafeStr_4549.localizations.registerParameter("pet.age","age",param1.toString());
         updateWindow();
      }
      
      private function updatePetRespect(param1:int, param2:Boolean) : void
      {
         _SafeStr_4549.localizations.registerParameter("infostand.text.petrespect","count",param1.toString());
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc5_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("petrespect_container") as _SafeCls_1828;
         var _loc3_:ITextWindow = _loc5_.findChildByName("petrespect_text") as ITextWindow;
         var _loc4_:_SafeCls_2133 = _loc5_.findChildByName("petrespect_icon") as _SafeCls_2133;
         _loc3_.visible = param2;
         _loc4_.visible = param2;
         _loc4_.x = _loc3_.x + _loc3_.width + 2;
         updateWindow();
      }
      
      private function showStatusContainer(param1:String, param2:Boolean) : void
      {
         var _loc3_:IItemListWindow = getStatusContainer(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
         }
      }
      
      private function getStatusContainer(param1:String) : IItemListWindow
      {
         if(_SafeStr_4641 == null)
         {
            return null;
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("status_container") as _SafeCls_1828;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.findChildByName("status_item_list_" + param1) as IItemListWindow;
      }
      
      private function updateStateWidget(param1:String, param2:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc8_:ITextWindow = null;
         var _loc7_:IItemListWindow = null;
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("status_container") as _SafeCls_1828;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_2270 = _loc3_.findChildByName(param1 + "_status_widget") as _SafeCls_2270;
         var _loc5_:_SafeCls_2028 = _loc4_.widget;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc10_:String = param1;
         if("growth" === _loc10_)
         {
            (_loc5_ as _SafeCls_2433).seconds = param2;
            _loc6_ = param2 > 0;
            _loc9_ = _loc4_.visible != _loc6_;
            _loc4_.visible = _loc6_;
            _loc8_ = _loc3_.findChildByName(param1 + "_status_text") as ITextWindow;
            if(_loc8_ != null)
            {
               _loc8_.visible = _loc6_;
            }
            if(_loc9_)
            {
               _loc7_ = _loc3_.findChildByName("status_item_list_monsterplant") as IItemListWindow;
               if(_loc7_ != null)
               {
                  _loc7_.arrangeListItems();
               }
            }
         }
      }
      
      private function updateStateElement(param1:String, param2:int, param3:int, param4:uint, param5:uint, param6:String = null) : void
      {
         var _loc8_:BitmapData = null;
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc7_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("status_container") as _SafeCls_1828;
         if(_loc7_ == null)
         {
            return;
         }
         var _loc10_:ITextWindow = _loc7_.findChildByName("status_" + param1 + "_value_text") as ITextWindow;
         if(_loc10_ != null)
         {
            _loc10_.text = param6 ?? param2 + "/" + param3;
         }
         var _loc9_:_SafeCls_2133 = _loc7_.findChildByName("status_" + param1 + "_bitmap") as _SafeCls_2133;
         if(_loc9_ != null)
         {
            _loc8_ = createPercentageBar(param2,param3,param4,param5);
            if(_loc8_ != null)
            {
               _loc9_.bitmap = _loc8_;
               _loc9_.width = _loc8_.width;
               _loc9_.height = _loc8_.height;
               _loc9_.invalidate();
            }
         }
         updateWindow();
      }
      
      protected function onButtonClicked(param1:WindowMouseEvent) : void
      {
         var _loc5_:RoomWidgetMessage = null;
         var _loc6_:String = null;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         switch(_loc2_.name)
         {
            case "btn_move":
               _loc6_ = "RWFAM_MOVE";
               break;
            case "btn_rotate":
               _loc6_ = "RWFUAM_ROTATE";
               break;
            case "btn_pick":
               _loc6_ = "RWUAM_PICKUP_PET";
               if(_SafeStr_4707 && _SafeStr_4707.getPetId() == _SafeStr_5975)
               {
                  _SafeStr_4707.showWindow(false);
               }
               break;
            case "btn_kick":
               _loc6_ = "RWUAM_PICKUP_PET";
               if(_SafeStr_4707 && _SafeStr_4707.getPetId() == _SafeStr_5975)
               {
                  _SafeStr_4707.showWindow(false);
               }
               break;
            case "btn_train":
               openTrainView();
               break;
            case "btn_buy_food":
               if(_catalog)
               {
                  _catalog.openCatalogPage("pet_accessories");
                  if(_habboTracking && !_habboTracking.disposed)
                  {
                     _habboTracking.trackGoogle("infostandBuyPetFoodButton","click");
                  }
               }
               break;
            case "btn_petrespect":
               _SafeStr_4549.userData.petRespectLeft -= 1;
               updateRespectButton();
               _loc6_ = " RWUAM_RESPECT_PET";
               break;
            case "btn_pettreat":
               _loc6_ = "RWUAM_TREAT_PET";
         }
         if(_loc6_ != null)
         {
            if(_loc6_ == "RWFAM_MOVE" || _loc6_ == "RWFUAM_ROTATE")
            {
               _loc4_ = _SafeStr_4549.petData.roomIndex;
               _loc7_ = 100;
               _loc5_ = new RoomWidgetFurniActionMessage(_loc6_,_loc4_,_loc7_,-1,null);
               _SafeStr_4549.messageListener.processWidgetMessage(_loc5_);
            }
            else
            {
               _loc8_ = _SafeStr_4549.petData.id;
               _loc5_ = new RoomWidgetUserActionMessage(_loc6_,_loc8_);
               _SafeStr_4549.messageListener.processWidgetMessage(_loc5_);
            }
         }
         updateWindow();
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _SafeStr_4549.close();
      }
      
      private function updateRespectButton() : void
      {
         var _loc1_:int = _SafeStr_4549.userData.petRespectLeft;
         _SafeStr_4549.localizations.registerParameter("infostand.button.petrespect","count",_loc1_.toString());
         showButton("petrespect",_loc1_ > 0);
      }
      
      protected function showButton(param1:String, param2:Boolean) : void
      {
         if(_buttonsContainer == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = _buttonsContainer.getChildByName(param1);
         if(_loc3_ != null)
         {
            _loc3_.visible = param2;
            arrangeButtons();
         }
      }
      
      protected function onButtonResized(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1728 = param1.window.parent;
         if(_loc2_ && _loc2_.tags.indexOf("CMD_BUTTON_REGION") > -1)
         {
            _loc2_.width = param1.window.width;
         }
      }
      
      private function arrangeButtons() : void
      {
         _buttonsContainer.width = 250;
         var _loc2_:Array = [];
         _buttonsContainer.groupChildrenWithTag("CMD_BUTTON_REGION",_loc2_,-1);
         var _loc1_:int = 250;
         var _loc3_:int = 0;
         for each(var _loc4_ in _loc2_)
         {
            if(_loc4_.visible)
            {
               if(_loc1_ - _loc4_.width < 0)
               {
                  _loc1_ = 250;
                  _loc3_ += 25 + 5;
               }
               _loc4_.x = _loc1_ - _loc4_.width;
               _loc4_.y = _loc3_;
               _loc1_ = _loc4_.x - 5;
            }
         }
         _buttonsContainer.height = _loc3_ + 25;
         updateWindow();
      }
      
      private function getSkillLevelIndex(param1:int, param2:Array) : int
      {
         var _loc3_:int = 0;
         for each(var _loc4_ in param2)
         {
            if(_loc4_ > 0 && param1 >= _loc4_)
            {
               _loc3_++;
            }
         }
         return _loc3_;
      }
      
      private function getLowerSkillTreshold(param1:int, param2:Array) : int
      {
         var _loc3_:int = 0;
         for each(var _loc4_ in param2)
         {
            if(_loc4_ > param1)
            {
               break;
            }
            _loc3_ = _loc4_;
         }
         return _loc3_;
      }
      
      private function getUpperSkillTreshold(param1:int, param2:Array) : int
      {
         var _loc5_:int = getLowerSkillTreshold(param1,param2);
         var _loc4_:int = param2.indexOf(_loc5_);
         var _loc3_:int = _loc5_;
         if(_loc4_ < param2.length - 1)
         {
            _loc3_ = int(param2[_loc4_ + 1]);
         }
         return _loc3_;
      }
      
      private function showRarityItem(param1:Boolean, param2:InfoStandPetData) : void
      {
         if(_SafeStr_4641 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = _SafeStr_4641.getListItemByName("status_container") as _SafeCls_1828;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_2270 = _loc3_.findChildByName("rarity_item_overlay_widget") as _SafeCls_2270;
         var _loc6_:_SafeCls_2028 = _loc4_.widget;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc5_:IRarityItemPreviewOverlayWidget = IRarityItemPreviewOverlayWidget(_loc6_);
         _loc5_.rarityLevel = param2.rarityLevel;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2028 = "_-72m"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2433 = "_-f1n"
 * @identifier _SafeCls_4062 = "_-Z2L"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4558 = "_-Y10"
 * @identifier _SafeStr_4641 = "_-42t"
 * @identifier _SafeStr_4707 = "_-P20"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_5975 = "_-5c"
 */
