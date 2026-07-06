package com.sulake.habbo.avatar
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar.common.AvatarEditorGridView;
   import com.sulake.habbo.avatar.common._SafeCls_3071;
   import com.sulake.habbo.avatar.effects.AvatarEditorGridViewEffects;
   import com.sulake.habbo.avatar.view.AvatarEditorNameChangeView;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class AvatarEditorView
   {
      
      public static var THUMB_WINDOW:_SafeCls_1828;
      
      public static var COLOUR_WINDOW:_SafeCls_1828;
      
      public static var TAB_BACKGROUND_COLOUR:int = 6710886;
      
      private static const SAVE_TIMEOUT_MS:int = 1500;
      
      private static const DEFAULT_LOCATION:Point = new Point(100,30);
      
      private var _SafeStr_4578:HabboAvatarEditor;
      
      private var _SafeStr_4585:_SafeCls_1828;
      
      private var _SafeStr_7805:String;
      
      private var _SafeStr_5019:ITabContextWindow;
      
      private var _SafeStr_4665:_SafeCls_2110;
      
      private var _SafeStr_5852:_SafeCls_1828;
      
      private var _SafeStr_5391:Timer;
      
      private var _SafeStr_6772:int = 4;
      
      private var _SafeStr_7931:String;
      
      private var _showWardrobeOnUpdate:Boolean = true;
      
      private var _availableCategories:Array = [];
      
      private var _allCategories:Array = ["generic","head","torso","legs","hotlooks","wardrobe","nfts"];
      
      private var _categoryContainers:Dictionary;
      
      private var _SafeStr_4604:_SafeCls_3071;
      
      private var _SafeStr_9017:_SafeCls_3071;
      
      private var _SafeStr_8336:AvatarEditorNameChangeView;
      
      public function AvatarEditorView(param1:HabboAvatarEditor, param2:Array)
      {
         super();
         _SafeStr_4578 = param1;
         _SafeStr_5391 = new Timer(1500,1);
         _SafeStr_5391.addEventListener("timer",onUpdate);
         if(param1.manager.getBoolean("effects.in.avatar.editor"))
         {
            _allCategories.push("effects");
         }
         if(param1.manager.getBoolean("clothing.misc.tab.enabled"))
         {
            _allCategories.push("misc");
         }
         if(param2 == null)
         {
            param2 = _allCategories;
         }
         for each(var _loc3_ in param2)
         {
            _availableCategories.push(_loc3_);
         }
         createWindow();
      }
      
      public function dispose() : void
      {
         var _loc3_:_SafeCls_1828 = null;
         var _loc2_:_SafeCls_1828 = null;
         var _loc1_:_SafeCls_1828 = null;
         if(_SafeStr_5391 != null)
         {
            _SafeStr_5391.stop();
            _SafeStr_5391.removeEventListener("timer",onUpdate);
            _SafeStr_5391 = null;
         }
         if(_SafeStr_5019)
         {
            _SafeStr_5019.dispose();
            _SafeStr_5019 = null;
         }
         if(_SafeStr_4585)
         {
            _SafeStr_4585.dispose();
            _SafeStr_4585 = null;
         }
         if(_SafeStr_5852 != null)
         {
            _SafeStr_5852.dispose();
            _SafeStr_5852 = null;
         }
         if(_SafeStr_4665)
         {
            _SafeStr_4665.dispose();
            _SafeStr_4665 = null;
         }
         if(_SafeStr_4585 != null)
         {
            _loc3_ = _SafeStr_4585.findChildByName("figureContainer") as _SafeCls_1828;
            if(_loc3_ != null)
            {
               while(_loc3_.numChildren > 0)
               {
                  _loc3_.removeChildAt(0);
               }
            }
            _loc2_ = _SafeStr_4585.findChildByName("contentArea") as _SafeCls_1828;
            if(_loc2_ != null)
            {
               while(_loc2_.numChildren > 0)
               {
                  _loc2_.removeChildAt(0);
               }
            }
            _loc1_ = _SafeStr_4585.findChildByName("sideContainer") as _SafeCls_1828;
            if(_loc1_ != null)
            {
               while(_loc1_.numChildren > 0)
               {
                  _loc1_.removeChildAt(0);
               }
            }
            _SafeStr_4578 = null;
         }
      }
      
      public function getFrame(param1:Array, param2:String = null) : _SafeCls_2110
      {
         if(_SafeStr_4665)
         {
            _SafeStr_4665.visible = true;
            _SafeStr_4665.activate();
            return _SafeStr_4665;
         }
         if(_SafeStr_4665)
         {
            _SafeStr_4665.dispose();
            _SafeStr_4665 = null;
         }
         var _loc3_:XmlAsset = _SafeStr_4578.manager.assets.getAssetByName("AvatarEditorFrame") as XmlAsset;
         if(_loc3_)
         {
            _SafeStr_4665 = _SafeStr_4578.manager.windowManager.buildFromXML(_loc3_.content as XML) as _SafeCls_2110;
         }
         if(_SafeStr_4665 == null)
         {
            return null;
         }
         var _loc4_:_SafeCls_1828 = _SafeStr_4665.findChildByName("maincontent") as _SafeCls_1828;
         if(!embedToContext(_loc4_,param1))
         {
            _SafeStr_4665.dispose();
            _SafeStr_4665 = null;
            return null;
         }
         if(param2 && _SafeStr_4665.header != null)
         {
            _SafeStr_4665.header.title.text = param2;
         }
         _SafeStr_4665.position = DEFAULT_LOCATION;
         _SafeStr_4665.findChildByName("header_button_close").procedure = windowEventProc;
         return _SafeStr_4665;
      }
      
      public function embedToContext(param1:_SafeCls_1828, param2:Array) : Boolean
      {
         var _loc3_:int = 0;
         if(!validateAvailableCategories(param2))
         {
            return false;
         }
         if(param1)
         {
            _loc3_ = int(param1.getChildIndex(_SafeStr_4585));
            if(_loc3_)
            {
               param1.removeChildAt(_loc3_);
            }
            param1.addChild(_SafeStr_4585);
         }
         else
         {
            if(_SafeStr_5852 == null)
            {
               _SafeStr_5852 = _SafeStr_4578.manager.windowManager.createWindow("avatarEditorContainer","",4,3,0x020000 | 1,new Rectangle(0,0,2,2),null,0) as _SafeCls_1828;
               _SafeStr_5852.addChild(_SafeStr_4585);
            }
            _loc3_ = int(_SafeStr_5852.getChildIndex(_SafeStr_4585));
            if(_loc3_)
            {
               param1.removeChildAt(_loc3_);
            }
            _SafeStr_5852.visible = true;
         }
         return true;
      }
      
      public function validateAvailableCategories(param1:Array) : Boolean
      {
         if(param1 == null)
         {
            return validateAvailableCategories(_allCategories);
         }
         if(param1.length != _availableCategories.length)
         {
            return false;
         }
         for each(var _loc2_ in param1)
         {
            if(_availableCategories.indexOf(_loc2_) < 0)
            {
               return false;
            }
         }
         return true;
      }
      
      private function onUpdate(param1:Event = null) : void
      {
         _SafeStr_5391.stop();
         if(_SafeStr_4585)
         {
            _SafeStr_4585.findChildByName("save").enable();
         }
      }
      
      public function show() : void
      {
         if(_SafeStr_4665)
         {
            _SafeStr_4665.visible = true;
         }
         else if(_SafeStr_4585)
         {
            _SafeStr_4585.visible = true;
         }
      }
      
      public function hide() : void
      {
         if(_SafeStr_4665)
         {
            _SafeStr_4665.visible = false;
         }
         else if(_SafeStr_4585)
         {
            _SafeStr_4585.visible = false;
         }
      }
      
      private function createWindow() : void
      {
         var _loc4_:int = 0;
         var _loc3_:ITabButtonWindow = null;
         var _loc5_:int = 0;
         var _loc7_:_SafeCls_1728 = null;
         if(_SafeStr_4585 == null)
         {
            _SafeStr_4585 = _SafeStr_4578.manager.windowManager.buildFromXML((_SafeStr_4578.manager.assets.getAssetByName("AvatarEditorContent") as XmlAsset).content as XML) as _SafeCls_1828;
         }
         if(THUMB_WINDOW == null)
         {
            THUMB_WINDOW = _SafeStr_4585.findChildByName("thumb_template") as _SafeCls_1828;
            if(THUMB_WINDOW)
            {
               _SafeStr_4585.removeChild(THUMB_WINDOW);
            }
         }
         if(COLOUR_WINDOW == null)
         {
            COLOUR_WINDOW = _SafeStr_4585.findChildByName("palette_template") as _SafeCls_1828;
            if(COLOUR_WINDOW)
            {
               _SafeStr_4585.removeChild(COLOUR_WINDOW);
            }
         }
         if(_SafeStr_4578.manager != null && _SafeStr_4578.manager.sessionData != null)
         {
            _SafeStr_4585.findChildByName("avatar_name").caption = _SafeStr_4578.manager.sessionData.userName;
            if(_SafeStr_4578.manager.getBoolean("premium.name.change.enabled"))
            {
               _SafeStr_4585.findChildByName("avatar_name_change").visible = true;
            }
         }
         _SafeStr_4585.procedure = windowEventProc;
         _SafeStr_5019 = _SafeStr_4585.findChildByName("mainTabs") as ITabContextWindow;
         var _loc1_:Vector.<String> = new Vector.<String>(0);
         _loc4_ = _SafeStr_5019.numTabItems - 1;
         while(_loc4_ >= 0)
         {
            _loc3_ = _SafeStr_5019.getTabItemAt(_loc4_);
            _loc1_.push(_loc3_.name);
            if(_loc3_ != null && _availableCategories.indexOf(_loc3_.name) < 0)
            {
               _SafeStr_5019.removeTabItem(_loc3_);
               _loc5_ = _loc4_ + 1;
               while(_loc5_ < _SafeStr_5019.numTabItems)
               {
                  _SafeStr_5019.getTabItemAt(_loc5_).x = _SafeStr_5019.getTabItemAt(_loc5_).x - _loc3_.width;
                  _loc5_++;
               }
            }
            _loc4_--;
         }
         _categoryContainers = new Dictionary();
         var _loc2_:_SafeCls_1828 = _SafeStr_4585.findChildByName("contentArea") as _SafeCls_1828;
         for each(var _loc6_ in _loc1_)
         {
            _loc7_ = _loc2_.findChildByName(_loc6_ + "_content");
            if(_loc7_)
            {
               _categoryContainers[_loc6_] = _loc2_.removeChild(_loc7_);
            }
         }
         _SafeStr_4604 = new AvatarEditorGridView(_SafeStr_4585.findChildByName("grid_container") as _SafeCls_1828);
         _SafeStr_9017 = new AvatarEditorGridViewEffects(_SafeStr_4585.findChildByName("grid_container") as _SafeCls_1828);
         _SafeStr_5019.selector.setSelected(_SafeStr_5019.getTabItemAt(0));
         update();
      }
      
      public function update() : void
      {
         var _loc1_:_SafeCls_1728 = _SafeStr_4585.findChildByName("wardrobeButtonContainer") as _SafeCls_1728;
         if(_loc1_ && _SafeStr_4578.manager.sessionData)
         {
            _loc1_.visible = _SafeStr_4578.manager.sessionData.hasClub && _SafeStr_4578.isSideContentEnabled();
            _loc1_.visible = _SafeStr_4578.isSideContentEnabled();
         }
         var _loc2_:String = "nothing";
         if(_SafeStr_7931 == "wardrobe" || _showWardrobeOnUpdate)
         {
            _loc2_ = "wardrobe";
         }
         if(!_SafeStr_4578.isSideContentEnabled())
         {
            _loc2_ = "nothing";
         }
         if(_SafeStr_4578.hasInvalidClubItems())
         {
            _SafeStr_4578.stripClubItems();
            _SafeStr_4578.disableClubClothing();
         }
         if(_SafeStr_4578.hasInvalidSellableItems())
         {
            _SafeStr_4578.stripInvalidSellableItems();
         }
         setSideContent(_loc2_);
         setViewToCategory(_SafeStr_7805);
      }
      
      public function toggleCategoryView(param1:String, param2:Boolean = false) : void
      {
         if(param2)
         {
         }
         setViewToCategory(param1);
      }
      
      private function toggleWardrobe() : void
      {
         if(_SafeStr_7931 == "wardrobe")
         {
            _showWardrobeOnUpdate = false;
            setSideContent("nothing");
         }
         else
         {
            setSideContent("wardrobe");
         }
      }
      
      private function setSideContent(param1:String) : void
      {
         if(_SafeStr_7931 == param1)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4585.findChildByName("sideContainer") as _SafeCls_1828;
         if(!_loc2_)
         {
            return;
         }
         var _loc4_:_SafeCls_1728 = null;
         switch(param1)
         {
            case "wardrobe":
               _loc4_ = _SafeStr_4578.getSideContentWindowContainer("wardrobe");
               break;
            case "nothing":
         }
         var _loc3_:_SafeCls_1728 = _loc2_.removeChildAt(0);
         if(_loc3_)
         {
            _SafeStr_4585.width -= _loc3_.width;
         }
         if(_loc4_)
         {
            _loc2_.addChild(_loc4_);
            _loc4_.visible = true;
            _loc2_.width = _loc4_.width;
         }
         else
         {
            _loc2_.width = 1;
         }
         _SafeStr_7931 = param1;
         if(_SafeStr_4665)
         {
            _SafeStr_4665.content.width = _SafeStr_4585.width;
         }
      }
      
      private function setViewToCategory(param1:String) : void
      {
         if(param1 == null || param1 == "")
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = _SafeStr_4585.findChildByName("contentArea") as _SafeCls_1828;
         if(_loc2_ == null)
         {
            return;
         }
         effectsParamViewContainer.visible = param1 == "effects";
         collectiblesAvatarInfoContainer.visible = false;
         if("nfts" == param1)
         {
            _showWardrobeOnUpdate = false;
            _SafeStr_4585.findChildByName("wardrobe").disable();
            setSideContent("nothing");
         }
         else
         {
            _SafeStr_4585.findChildByName("wardrobe").enable();
         }
         var _loc4_:_SafeCls_1728 = _loc2_.getChildAt(0);
         _loc2_.removeChild(_loc4_);
         _loc2_.invalidate();
         var _loc3_:_SafeCls_1728 = _SafeStr_4578.getCategoryWindowContainer(param1);
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_4604.window.visible = false;
         _loc3_.visible = true;
         _loc2_.addChild(_loc3_);
         _SafeStr_4578.activateCategory(param1);
         _SafeStr_7805 = param1;
         _SafeStr_5019.selector.setSelected(_SafeStr_5019.getTabItemByName(param1));
      }
      
      public function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:String = null;
         var _loc6_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         if(param1.type == "WE_SELECTED")
         {
            _loc3_ = (param2 as ITabContextWindow).selector.getSelected().name;
            if(_loc3_ != _SafeStr_7805)
            {
               _loc6_ = false;
               _loc4_ = false;
               _loc5_ = false;
               if(_loc3_ != "effects" && _loc3_ != "hotlooks")
               {
                  if(_SafeStr_4578.hasNftOutfit() && "nfts" == _loc3_)
                  {
                     _loc5_ = true;
                  }
                  else if(_SafeStr_4578.hasNftOutfit() && _loc3_ != "nfts")
                  {
                     _loc6_ = true;
                  }
                  else if(editor.hasSetNftOutfitInViewer() && _loc3_ != "nfts")
                  {
                     _loc4_ = true;
                  }
               }
               if(_SafeStr_4578.hasNftOutfit() && _loc3_ == "effects")
               {
                  _loc5_ = true;
               }
               _SafeStr_4578.toggleAvatarEditorPage(_loc3_);
               if(_loc6_)
               {
                  _SafeStr_4578.loadFallbackFigure();
               }
               else if(_loc4_)
               {
                  _SafeStr_4578.loadRollbackFigure();
               }
               else if(_loc5_)
               {
                  _SafeStr_4578.loadNftFigure();
               }
            }
         }
         else if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "save":
                  if(!_SafeStr_4578.isDevelopmentEditor() && _SafeStr_4578.hasInvalidSellableItems())
                  {
                     startSellablePurchase();
                     _SafeStr_5391.start();
                     _SafeStr_4585.findChildByName("save").disable();
                     return;
                  }
                  if(!_SafeStr_4578.isDevelopmentEditor() && _SafeStr_4578.hasInvalidClubItems())
                  {
                     _SafeStr_4578.openHabboClubAdWindow();
                     _SafeStr_5391.start();
                     _SafeStr_4585.findChildByName("save").disable();
                     return;
                  }
                  _SafeStr_5391.start();
                  _SafeStr_4585.findChildByName("save").disable();
                  _SafeStr_4578.saveCurrentSelection();
                  _SafeStr_4578.manager.close(_SafeStr_4578.instanceId);
                  break;
               case "cancel":
               case "header_button_close":
                  if(_SafeStr_4578.hasInvalidClubItems())
                  {
                     _SafeStr_4578.stripClubItems();
                     _SafeStr_4578.disableClubClothing();
                  }
                  _SafeStr_4578.manager.close(_SafeStr_4578.instanceId);
                  break;
               case "rotate_avatar":
                  _SafeStr_6772 = _SafeStr_6772 + 1;
                  if(_SafeStr_6772 > 7)
                  {
                     _SafeStr_6772 = 0;
                  }
                  _SafeStr_4578.figureData.direction = _SafeStr_6772;
                  break;
               case "wardrobe":
                  toggleWardrobe();
                  break;
               case "avatar_name_change":
                  if(_SafeStr_8336 != null)
                  {
                     _SafeStr_8336.focus();
                     break;
                  }
                  _SafeStr_8336 = new AvatarEditorNameChangeView(this,_SafeStr_4585.x + _SafeStr_4585.width,_SafeStr_4585.y);
            }
         }
      }
      
      private function startSellablePurchase() : void
      {
         if(_SafeStr_4578.manager.catalog)
         {
            _SafeStr_4578.manager.catalog.openCatalogPage(_SafeStr_4578.manager.getProperty("catalog.clothes.page"));
         }
      }
      
      public function get effectsParamViewContainer() : _SafeCls_1828
      {
         return _SafeCls_1828(_SafeStr_4585.findChildByName("effectParamsContainer"));
      }
      
      public function get collectiblesAvatarInfoContainer() : _SafeCls_1828
      {
         return _SafeCls_1828(_SafeStr_4585.findChildByName("collectible_avatar_info"));
      }
      
      public function getCategoryContainer(param1:String) : _SafeCls_1728
      {
         return _categoryContainers[param1];
      }
      
      public function get gridView() : _SafeCls_3071
      {
         return _SafeStr_4604;
      }
      
      public function getFigureContainer() : _SafeCls_2270
      {
         return _SafeStr_4585.findChildByName("avatarWidget") as _SafeCls_2270;
      }
      
      public function get effectsGridView() : _SafeCls_3071
      {
         return _SafeStr_9017;
      }
      
      public function get editor() : HabboAvatarEditor
      {
         return _SafeStr_4578;
      }
      
      public function get avatarEditorNameChangeView() : AvatarEditorNameChangeView
      {
         return _SafeStr_8336;
      }
      
      public function get currentViewId() : String
      {
         return _SafeStr_7805;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3071 = "_-Af"
 * @identifier _SafeStr_4578 = "_-Y9"
 * @identifier _SafeStr_4585 = "_-5v"
 * @identifier _SafeStr_4604 = "_-T2e"
 * @identifier _SafeStr_4665 = "_-UW"
 * @identifier _SafeStr_5019 = "_-iS"
 * @identifier _SafeStr_5391 = "_-H2Z"
 * @identifier _SafeStr_5852 = "_-52O"
 * @identifier _SafeStr_6772 = "_-YM"
 * @identifier _SafeStr_7805 = "_-8F"
 * @identifier _SafeStr_7931 = "_-01L"
 * @identifier _SafeStr_8336 = "_-E1f"
 * @identifier _SafeStr_9017 = "_-12E"
 */
