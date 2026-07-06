package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.NeighborhoodFloor;
   import com.sulake.habbo.roomevents.wired_setup.common.utils.SpiralUtils;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.AssetButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.AssetButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.AssetButtonRowPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.FloorDrawingPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications.FloorEditorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.geom.Point;
   
   public class InNeighborhood extends DefaultSelectorType
   {
      
      private static var _drawModes:Array = ["add_tile","remove_tile","set_root_tile"];
      
      private var _drawMode:String = "add_tile";
      
      private var _SafeStr_5140:Point;
      
      private var _floor:NeighborhoodFloor;
      
      private var _SafeStr_6999:Boolean;
      
      private var _SafeStr_9276:FloorEditorPreset;
      
      private var _SafeStr_5173:FloorDrawingPreset;
      
      private var _SafeStr_7094:NamedNumberInputPreset;
      
      private var _SafeStr_7477:NamedNumberInputPreset;
      
      private var _drawButtonsByMode:Object;
      
      private var _preferBigMode:Boolean = false;
      
      private var _inBigMode:Boolean = false;
      
      private var _SafeStr_8712:AssetButtonPreset;
      
      public function InNeighborhood()
      {
         super();
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function onInit(param1:HabboUserDefinedRoomEvents) : void
      {
         super.onInit(param1);
         setRootTileInternal(0,0,false);
         var _loc2_:Array = SpiralUtils.parseSpiralVector([],NeighborhoodFloor.RADIUS);
         _floor = new NeighborhoodFloor(_loc2_,!_preferBigMode,onDrawingChanged);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _inBigMode = _preferBigMode;
         _SafeStr_6999 = param1.getBoolean(0);
         setRootTileInternal(param1.intParams[1],param1.intParams[2],true);
         setMode("add_tile");
         var _loc2_:Array = SpiralUtils.parseSpiralVector(param1.intParams.slice(3),NeighborhoodFloor.RADIUS);
         _floor = new NeighborhoodFloor(_loc2_,!_inBigMode,onDrawingChanged);
         if(!_inBigMode && !_floor.smallModeAllowed())
         {
            _floor.smallMode = false;
            _inBigMode = true;
         }
         if(_SafeStr_5173 != null)
         {
            _SafeStr_5173.setFloor(_floor);
            _SafeStr_5173.setMode(_drawMode);
         }
         updateResolutionButtonUI();
         roomEventsCtrl.resizeFrame();
      }
      
      private function updateResolutionButtonUI() : void
      {
         _SafeStr_8712.disabled = !_floor.smallModeAllowed();
         _SafeStr_8712.assetName = _inBigMode ? "reduce_image" : "enlarge_image";
      }
      
      override public function onEditEnd() : void
      {
         super.onEditEnd();
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_6999 ? 1 : 0);
         _loc1_.push(_SafeStr_5140.x);
         _loc1_.push(_SafeStr_5140.y);
         return _loc1_.concat(SpiralUtils.createSpiralVector(_floor.floorPlanCache,NeighborhoodFloor.RADIUS));
      }
      
      private function setMode(param1:String) : void
      {
         var _loc2_:AssetButtonPreset = null;
         _drawMode = param1;
         if(_SafeStr_5173 != null)
         {
            _SafeStr_5173.setMode(_drawMode);
         }
         if(_drawButtonsByMode == null)
         {
            return;
         }
         for each(var _loc3_ in _drawModes)
         {
            _loc2_ = _drawButtonsByMode[_loc3_];
            if(_loc2_ != null)
            {
               _loc2_.selected = _drawMode == _loc3_;
            }
         }
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.neighborhood";
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_6999 = param2 == WiredInputSourcePicker.USER_SOURCE;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_6999 ? WiredInputSourcePicker.USER_SOURCE : WiredInputSourcePicker._SafeStr_4603;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      private function updateRootInputText() : void
      {
         if(_SafeStr_7094 != null)
         {
            _SafeStr_7094.value = _SafeStr_5140.x;
         }
         if(_SafeStr_7477 != null)
         {
            _SafeStr_7477.value = _SafeStr_5140.y;
         }
      }
      
      private function setRootTileInternal(param1:int, param2:int, param3:Boolean) : void
      {
         if(_SafeStr_5140 == null)
         {
            _SafeStr_5140 = new Point(param1,param2);
         }
         else
         {
            _SafeStr_5140.x = param1;
            _SafeStr_5140.y = param2;
         }
         updateRootInputText();
         if(param3 && _SafeStr_5173 != null)
         {
            _SafeStr_5173.setRootTile(param1,param2);
         }
      }
      
      private function onRootXChanged(param1:int) : void
      {
         setRootTileInternal(param1,_SafeStr_5140.y,true);
      }
      
      private function onRootYChanged(param1:int) : void
      {
         setRootTileInternal(_SafeStr_5140.x,param1,true);
      }
      
      private function onRootTileChangedFromPreset(param1:int, param2:int) : void
      {
         setRootTileInternal(param1,param2,false);
      }
      
      private function toggleScreenSize() : void
      {
         _inBigMode = !_inBigMode;
         _preferBigMode = _inBigMode;
         _floor.smallMode = !_inBigMode;
         _SafeStr_5173.setFloor(_floor);
         updateResolutionButtonUI();
         roomEventsCtrl.resizeFrame();
      }
      
      private function onDrawingChanged() : void
      {
         updateResolutionButtonUI();
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var xyRow:SimpleListViewPreset;
         var createdButtons:Vector.<AssetButtonPreset>;
         var i:int;
         var list:SimpleListViewPreset;
         var section:SectionPreset;
         var presetManager:PresetManager = param1;
         var wiredStyle:WiredStyle = param2;
         var builder:WiredUIBuilder = param3;
         var buttonConfigs:Array = [new AssetButtonParam("add","",function():void
         {
            setMode(_drawModes[0]);
         }),new AssetButtonParam("remove","",function():void
         {
            setMode(_drawModes[1]);
         },true),new AssetButtonParam("reference","",function():void
         {
            setMode(_drawModes[2]);
         }),new AssetButtonParam("enlarge_image","",toggleScreenSize,false,true)];
         var buttonRow:AssetButtonRowPreset = presetManager.createAssetButtonRow(buttonConfigs);
         _SafeStr_5173 = presetManager.createFloorDrawingPreset(onRootTileChangedFromPreset);
         _SafeStr_9276 = presetManager.createFloorEditorPreset(buttonRow,_SafeStr_5173);
         _SafeStr_8712 = buttonRow.buttons[3];
         if(_floor != null)
         {
            _SafeStr_5173.setFloor(_floor);
            _SafeStr_5173.setRootTile(_SafeStr_5140.x,_SafeStr_5140.y);
            _SafeStr_5173.setMode(_drawMode);
         }
         _SafeStr_7094 = presetManager.createNamedNumberInput(new NumberInputParam(0,-64,64,20),"x:");
         _SafeStr_7477 = presetManager.createNamedNumberInput(new NumberInputParam(0,-64,64,20),"y:");
         _SafeStr_7094.onValueChange = onRootXChanged;
         _SafeStr_7477.onValueChange = onRootYChanged;
         xyRow = presetManager.createSimpleListView(false,[_SafeStr_7094,_SafeStr_7477]);
         xyRow.spacing = wiredStyle.genericHorizontalSpacing;
         _drawButtonsByMode = {};
         createdButtons = buttonRow.buttons;
         i = 0;
         while(i < _drawModes.length && i < createdButtons.length)
         {
            _drawButtonsByMode[_drawModes[i]] = createdButtons[i];
            i = i + 1;
         }
         setMode(_drawMode);
         list = presetManager.createSimpleListView(true,[_SafeStr_9276,xyRow.alignRight()]);
         section = presetManager.createSection(l("neighborhood_selection"),list);
         builder.addElements(section);
      }
      
      override public function get widthModifier() : Number
      {
         if(_inBigMode)
         {
            return 1.7;
         }
         return 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_5140 = "_-pP"
 * @identifier _SafeStr_5173 = "_-LD"
 * @identifier _SafeStr_6999 = "_-81q"
 * @identifier _SafeStr_7094 = "_-912"
 * @identifier _SafeStr_7477 = "_-F1A"
 * @identifier _SafeStr_8712 = "_-d18"
 * @identifier _SafeStr_9276 = "_-Cc"
 */
