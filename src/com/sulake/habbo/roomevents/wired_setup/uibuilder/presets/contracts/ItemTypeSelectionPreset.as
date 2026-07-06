package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedTextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts.itemtable.ItemTypeTableObject;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   
   public class ItemTypeSelectionPreset extends WiredUIPreset
   {
      
      public static const COL_FURNI_CODE:String = "furni_code";
      
      public static const COL_FURNI_NAME:String = "furni_name";
      
      public static const COL_FURNI_TYPE:String = "furni_type";
      
      private static const TYPE_POSTER:String = "poster";
      
      private static const POSTER_IDS:Array = [1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,83,500,501,502,503,504,505,506,507,508,509,510,511,512,513,514,515,516,517,518,520,521,522,523,1000,1001,1002,1003,1004,1005,1006,2000,2001,2002,2003,2004,2005,2006,2007,2008];
      
      private var _SafeStr_5256:IItemListWindow;
      
      private var _allFurnis:Vector.<ItemTypeTableObject>;
      
      private var _SafeStr_5490:NamedTextInputPreset;
      
      private var _SafeStr_5882:NamedTextInputPreset;
      
      private var _SafeStr_5771:_SafeCls_1828;
      
      private var _SafeStr_5262:TableView;
      
      private var _SafeStr_5944:TextPreset;
      
      private var _SafeStr_4690:ChestItemType;
      
      private var _ignoreListeners:Boolean;
      
      private var _SafeStr_6587:Boolean = false;
      
      private var _listeners:Array = [];
      
      public function ItemTypeSelectionPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
         _SafeStr_5256 = param2.createLayout("vertical_list_view") as IItemListWindow;
         _SafeStr_5256.spacing = param3.genericVerticalSpacing;
         createAllFurnis();
         _SafeStr_5490 = param2.createNamedTextInput(new TextInputParam("",-1,"${wiredcontracts.element.itemtype.furni_code.placeholder}",150,null,false),"${wiredcontracts.element.itemtype.furni_code}");
         _SafeStr_5882 = param2.createNamedTextInput(new TextInputParam("",220,"",150),"${wiredcontracts.element.itemtype.search}");
         _SafeStr_5771 = param2.createLayout("container_view") as _SafeCls_1828;
         _SafeStr_5771.width = 350;
         _SafeStr_5771.height = 234;
         var _loc4_:TextParam = new TextParam(1);
         _SafeStr_5944 = param2.createText("-",_loc4_);
         _SafeStr_5944.halfBlend();
         _SafeStr_5256.addListItem(_SafeStr_5490.window);
         _SafeStr_5256.addListItem(_SafeStr_5882.window);
         _SafeStr_5256.addListItem(_SafeStr_5771);
         _SafeStr_5256.addListItem(_SafeStr_5944.window);
         _SafeStr_5882.addEventListener("WE_CHANGE",onSearchChanged);
         createTableView();
         refreshShowCount();
      }
      
      private function refreshShowCount() : void
      {
         var _loc1_:String = localizations.getLocalizationWithParams("wiredcontracts.element.show_count","","amount",_SafeStr_5262.rowCount);
         _SafeStr_5944.text = _loc1_;
      }
      
      private function createAllFurnis() : void
      {
         var item:_SafeCls_2302;
         var tableObject:ItemTypeTableObject;
         var fullCode:String;
         var localizedName:String;
         var chestItemType:ChestItemType;
         var posterTypeId:int;
         var localization:_SafeCls_85;
         var posterId:int;
         var key:String;
         _allFurnis = new Vector.<ItemTypeTableObject>();
         var sessionData:ISessionDataManager = _roomEvents.sessionDataManager;
         var allFloorItemData:Array = sessionData.getAllFloorItemDatas();
         var allWallItemData:Array = sessionData.getAllWallItemDatas();
         for each(item in allFloorItemData)
         {
            fullCode = item.fullName;
            if(fullCode != "")
            {
               localizedName = item.localizedName;
               if(localizedName == "")
               {
                  localizedName = fullCode;
               }
               chestItemType = new ChestItemType(false,item.id,null);
               tableObject = new ItemTypeTableObject(chestItemType,localizedName,fullCode);
               _allFurnis.push(tableObject);
            }
         }
         posterTypeId = -1;
         for each(item in allWallItemData)
         {
            if(fullCode != "")
            {
               if(item.className == "poster")
               {
                  posterTypeId = item.id;
               }
               else
               {
                  fullCode = item.fullName;
                  localizedName = item.localizedName;
                  if(localizedName == "")
                  {
                     localizedName = fullCode;
                  }
                  chestItemType = new ChestItemType(true,item.id,null);
                  tableObject = new ItemTypeTableObject(chestItemType,localizedName,fullCode);
                  _allFurnis.push(tableObject);
               }
            }
         }
         localization = _roomEvents.localization;
         if(posterTypeId != -1)
         {
            for each(posterId in POSTER_IDS)
            {
               fullCode = "poster*" + posterId;
               key = "poster_" + posterId + "_name";
               localizedName = localization.getLocalization(key,key);
               chestItemType = new ChestItemType(true,posterTypeId,String(posterId));
               tableObject = new ItemTypeTableObject(chestItemType,localizedName,fullCode);
               _allFurnis.push(tableObject);
            }
         }
         _allFurnis.sort(function(param1:ItemTypeTableObject, param2:ItemTypeTableObject):int
         {
            return param1.localizedName.localeCompare(param2.localizedName);
         });
      }
      
      private function createTableView() : void
      {
         _SafeStr_5262 = new TableView(_roomEvents.windowManager,_SafeStr_5771,false,false);
         var _loc1_:Array = [new TableColumn("furni_name","${wiredcontracts.element.itemtype.col.furni_name}",0.5,"left"),new TableColumn("furni_code","${wiredcontracts.element.itemtype.col.furni_code}",0.3,"left"),new TableColumn("furni_type","${wiredcontracts.element.itemtype.col.furni_type}",0.2,"left")];
         _SafeStr_5262.initialize(Vector.<TableColumn>(_loc1_),true,true);
         _SafeStr_5262.onRowClickedCallback = onListItemClicked;
         _SafeStr_5262.setObjects(Vector.<ITableObject>(_allFurnis));
         _SafeStr_6587 = true;
      }
      
      private function onListItemClicked(param1:ItemTypeTableObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         selectedItem = param1.chestItemType;
      }
      
      public function get selectedItem() : ChestItemType
      {
         return _SafeStr_4690;
      }
      
      public function get furniDataForSelectedItem() : _SafeCls_2302
      {
         if(_SafeStr_4690 == null)
         {
            return null;
         }
         var _loc1_:ISessionDataManager = _roomEvents.sessionDataManager;
         if(_SafeStr_4690.isWallItem)
         {
            return _loc1_.getWallItemData(_SafeStr_4690.typeId);
         }
         return _loc1_.getFloorItemData(_SafeStr_4690.typeId);
      }
      
      public function resetInteractions() : void
      {
         _ignoreListeners = true;
         _SafeStr_5882.text = "";
         _ignoreListeners = false;
         updateFilters();
         _SafeStr_5262.resetScrollingNextUpdate();
      }
      
      private function onSearchChanged(param1:_SafeCls_1884) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         updateFilters();
      }
      
      private function updateFilters() : void
      {
         var _loc2_:* = undefined;
         var _loc4_:Array = null;
         var _loc3_:String = _SafeStr_5882.text.toLowerCase();
         if(_loc3_.length < 2)
         {
            if(_SafeStr_6587)
            {
               return;
            }
            _loc2_ = _allFurnis;
            _SafeStr_6587 = true;
         }
         else
         {
            _loc4_ = _loc3_.split(" ");
            _loc2_ = new Vector.<ItemTypeTableObject>();
            for each(var _loc5_ in _allFurnis)
            {
               var _loc7_:int = 0;
               var _loc6_:Array = _loc4_;
               do
               {
                  for each(var _loc1_ in _loc6_)
                  {
                  }
                  _loc2_.push(_loc5_);
                  break;
               }
               while(_loc5_.matchesSubstring(_loc3_));
            }
            _SafeStr_6587 = false;
         }
         _SafeStr_5262.setObjects(Vector.<ITableObject>(_loc2_));
         refreshShowCount();
      }
      
      public function set selectedItem(param1:ChestItemType) : void
      {
         var _loc3_:_SafeCls_2302 = null;
         _SafeStr_4690 = param1;
         notifyListeners(param1);
         if(param1 == null)
         {
            _SafeStr_5490.text = "";
            return;
         }
         var _loc2_:ISessionDataManager = _roomEvents.sessionDataManager;
         if(param1.isWallItem)
         {
            _loc3_ = _loc2_.getWallItemData(param1.typeId);
         }
         else
         {
            _loc3_ = _loc2_.getFloorItemData(param1.typeId);
         }
         if(_loc3_ == null)
         {
            _SafeStr_4690 = null;
            _SafeStr_5490.text = "";
            notifyListeners(null);
            return;
         }
         if(param1.isWallItem && _loc3_.className == "poster")
         {
            _SafeStr_5490.text = "poster*" + param1.legacyPosterId;
            return;
         }
         _SafeStr_5490.text = _loc3_.fullName;
      }
      
      public function addListener(param1:Function) : void
      {
         _listeners.push(param1);
      }
      
      private function notifyListeners(param1:ChestItemType) : void
      {
         for each(var _loc2_ in _listeners)
         {
            _loc2_(param1);
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _SafeStr_5256;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_5256.width = param1;
         _SafeStr_5490.resizeToWidth(param1);
         _SafeStr_5882.resizeToWidth(param1);
         _SafeStr_5944.resizeToWidth(param1);
         var _loc2_:int = int(_SafeStr_5771.width);
         var _loc3_:int = param1;
         if(_loc2_ != _loc3_)
         {
            _SafeStr_5771.width = _loc3_;
            _SafeStr_5262.resizeHorizontally();
         }
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_5490,_SafeStr_5882,_SafeStr_5944];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_5262 != null)
         {
            _SafeStr_5262.dispose();
            _SafeStr_5262 = null;
         }
         super.dispose();
         if(_SafeStr_5256 != null)
         {
            _SafeStr_5256.dispose();
            _SafeStr_5256 = null;
         }
         _allFurnis = null;
         _SafeStr_5490 = null;
         _SafeStr_5882 = null;
         _SafeStr_5771 = null;
         _SafeStr_4690 = null;
         _SafeStr_5944 = null;
         _listeners = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_5256 = "_-21k"
 * @identifier _SafeStr_5262 = "_-n1C"
 * @identifier _SafeStr_5490 = "_-6f"
 * @identifier _SafeStr_5771 = "_-B1d"
 * @identifier _SafeStr_5882 = "_-12x"
 * @identifier _SafeStr_5944 = "_-E2d"
 * @identifier _SafeStr_6587 = "_-lY"
 */
